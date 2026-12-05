use flate2::read::GzDecoder;
use flate2::write::GzEncoder;
use flate2::Compression;
use serde::{Deserialize, Serialize};
use std::fs::{self, File};
use std::io::{Read, Write};
use std::path::{Path, PathBuf};
use tar::{Archive, Builder};

#[derive(Serialize, Deserialize)]
pub struct ResourceManifest {
    pub version: String,
    pub created_at: String,
    pub entry_point: String,
    pub files: Vec<ResourceFile>,
}

#[derive(Serialize, Deserialize)]
pub struct ResourceFile {
    pub path: String,
    pub original_size: u64,
    pub compressed_size: u64,
}

pub struct Packer {
    manifest: ResourceManifest,
}

impl Packer {
    pub fn new(entry_point: &str) -> Self {
        Self {
            manifest: ResourceManifest {
                version: "1.0".to_string(),
                created_at: chrono_lite_now(),
                entry_point: entry_point.to_string(),
                files: Vec::new(),
            },
        }
    }

    pub fn add_directory(&mut self, source_dir: &Path) -> std::io::Result<()> {
        let mut entries: Vec<PathBuf> = Vec::new();

        for entry in walkdir::WalkDir::new(source_dir) {
            let entry = entry.map_err(|e| std::io::Error::new(std::io::ErrorKind::Other, e))?;
            if entry.file_type().is_file() {
                entries.push(entry.path().to_path_buf());
            }
        }

        for file_path in entries {
            let relative_path = file_path
                .strip_prefix(source_dir)
                .unwrap_or(&file_path)
                .to_string_lossy()
                .replace('\\', "/");

            let file = File::open(&file_path)?;
            let original_size = file.metadata()?.len();

            self.manifest.files.push(ResourceFile {
                path: relative_path,
                original_size,
                compressed_size: 0,
            });
        }

        Ok(())
    }

    pub fn pack(&self, source_dir: &Path, output_file: &Path) -> std::io::Result<()> {
        let encoder = GzEncoder::new(Vec::new(), Compression::default());
        let mut tar_builder = Builder::new(encoder);

        for entry in walkdir::WalkDir::new(source_dir) {
            let entry = entry.map_err(|e| std::io::Error::new(std::io::ErrorKind::Other, e))?;
            if !entry.file_type().is_file() {
                continue;
            }

            let full_path = entry.path();
            let relative_path = full_path
                .strip_prefix(source_dir)
                .unwrap_or(full_path)
                .to_string_lossy()
                .replace('\\', "/");

            tar_builder.append_path_with_name(full_path, &relative_path)?;
        }

        let encoder = tar_builder.into_inner()?;
        let tar_data = encoder.finish()?;

        let manifest_json = serde_json::to_string(&self.manifest).unwrap();
        let manifest_bytes = manifest_json.as_bytes();

        let output = File::create(output_file)?;
        let mut writer = std::io::BufWriter::new(output);

        let manifest_len = (manifest_bytes.len() as u32).to_le_bytes();
        writer.write_all(&manifest_len)?;
        writer.write_all(manifest_bytes)?;
        writer.write_all(&tar_data)?;

        println!(
            "Packed {} files into {}",
            self.manifest.files.len(),
            output_file.display()
        );
        println!("Manifest size: {} bytes", manifest_bytes.len());
        println!("Compressed data size: {} bytes", tar_data.len());

        Ok(())
    }
}

pub struct Loader {
    manifest: ResourceManifest,
    data: Vec<u8>,
}

impl Loader {
    pub fn load(resource_file: &Path) -> std::io::Result<Self> {
        let mut file = File::open(resource_file)?;
        let mut buffer = Vec::new();
        file.read_to_end(&mut buffer)?;

        let header = buffer.get(..4).ok_or_else(|| {
            std::io::Error::new(std::io::ErrorKind::InvalidData, "resource header is truncated")
        })?;
        let manifest_len = u32::from_le_bytes(header.try_into().unwrap()) as usize;
        let data_offset = 4usize.checked_add(manifest_len).ok_or_else(|| {
            std::io::Error::new(std::io::ErrorKind::InvalidData, "manifest length overflows")
        })?;
        let manifest_bytes = buffer.get(4..data_offset).ok_or_else(|| {
            std::io::Error::new(std::io::ErrorKind::InvalidData, "resource manifest is truncated")
        })?;
        let manifest: ResourceManifest = serde_json::from_slice(manifest_bytes)
            .map_err(|e| std::io::Error::new(std::io::ErrorKind::InvalidData, e))?;

        let data = buffer[data_offset..].to_vec();

        Ok(Self { manifest, data })
    }

    pub fn extract_all(&self, target_dir: &Path) -> std::io::Result<()> {
        fs::create_dir_all(target_dir)?;

        let decoder = GzDecoder::new(&self.data[..]);
        let mut archive = Archive::new(decoder);

        archive.unpack(target_dir)?;

        println!(
            "Extracted {} files to {}",
            self.manifest.files.len(),
            target_dir.display()
        );
        Ok(())
    }

    pub fn get_entry_point(&self) -> &str {
        &self.manifest.entry_point
    }

    pub fn extract_and_run(&self, target_dir: &Path) -> std::io::Result<std::process::Child> {
        self.extract_all(target_dir)?;

        let entry_path = target_dir.join(&self.manifest.entry_point);
        let mut cmd = std::process::Command::new(&entry_path);
        cmd.current_dir(target_dir);
        cmd.spawn()
            .map_err(|e| std::io::Error::new(std::io::ErrorKind::Other, e))
    }

    pub fn file_count(&self) -> usize {
        self.manifest.files.len()
    }

    pub fn entry_point(&self) -> &str {
        &self.manifest.entry_point
    }
}

fn chrono_lite_now() -> String {
    use std::time::{SystemTime, UNIX_EPOCH};
    let duration = SystemTime::now().duration_since(UNIX_EPOCH).unwrap();
    format!("{}", duration.as_secs())
}

#[cfg(test)]
mod tests {
    use super::{Loader, Packer};
    use std::fs;
    use std::path::PathBuf;
    use std::time::{SystemTime, UNIX_EPOCH};

    fn test_dir(label: &str) -> PathBuf {
        let nonce = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_nanos();
        std::env::temp_dir().join(format!("lc2self-extract-{label}-{nonce}"))
    }

    #[test]
    fn packed_resource_extracts_files() {
        let root = test_dir("roundtrip");
        let source = root.join("source");
        let output = root.join("resource.bin");
        let extracted = root.join("extracted");
        fs::create_dir_all(source.join("nested")).unwrap();
        fs::write(source.join("nested/app.txt"), b"hello from archive").unwrap();

        let mut packer = Packer::new("nested/app.txt");
        packer.add_directory(&source).unwrap();
        packer.pack(&source, &output).unwrap();

        let loader = Loader::load(&output).unwrap();
        assert_eq!(loader.file_count(), 1);
        assert_eq!(loader.entry_point(), "nested/app.txt");
        loader.extract_all(&extracted).unwrap();
        assert_eq!(fs::read(extracted.join("nested/app.txt")).unwrap(), b"hello from archive");

        fs::remove_dir_all(root).unwrap();
    }

    #[test]
    fn truncated_resource_returns_invalid_data() {
        let path = test_dir("truncated");
        fs::write(&path, [1, 2, 3]).unwrap();

        let error = match Loader::load(&path) {
            Ok(_) => panic!("truncated resource unexpectedly loaded"),
            Err(error) => error,
        };
        assert_eq!(error.kind(), std::io::ErrorKind::InvalidData);

        fs::remove_file(path).unwrap();
    }
}
