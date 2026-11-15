use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};
use std::ffi::OsStr;
use std::fs::{self, File, OpenOptions};
use std::io::{self, BufReader, BufWriter, Read, Write};
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicU64, Ordering};
use std::time::{SystemTime, UNIX_EPOCH};

const BUFFER_SIZE: usize = 1024 * 1024;
static STAGING_COUNTER: AtomicU64 = AtomicU64::new(0);

#[derive(Debug, thiserror::Error)]
pub enum Error {
    #[error("{0}")]
    Message(String),
    #[error("I/O error: {0}")]
    Io(#[from] io::Error),
    #[error("JSON error: {0}")]
    Json(#[from] serde_json::Error),
}

pub type Result<T> = std::result::Result<T, Error>;

#[derive(Debug, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
struct Manifest {
    format: String,
    version: u64,
    original_name: Option<String>,
    original_size: u64,
    chunk_size: u64,
    hash_algorithm: String,
    original_sha256: String,
    chunks: Vec<Chunk>,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
struct Chunk {
    index: u64,
    file: String,
    size: u64,
    sha256: String,
}

pub fn parse_size(input: &str) -> std::result::Result<u64, String> {
    let suffixes = [
        ("KiB", 1024_u64),
        ("MiB", 1024_u64.pow(2)),
        ("GiB", 1024_u64.pow(3)),
        ("TiB", 1024_u64.pow(4)),
    ];
    let (digits, multiplier) = suffixes
        .iter()
        .find_map(|(suffix, multiplier)| {
            input
                .strip_suffix(suffix)
                .map(|digits| (digits, *multiplier))
        })
        .unwrap_or((input, 1));
    if digits.is_empty() || !digits.bytes().all(|byte| byte.is_ascii_digit()) {
        return Err(
            "size must be a positive decimal integer optionally followed by KiB, MiB, GiB, or TiB"
                .into(),
        );
    }
    let value = digits
        .parse::<u64>()
        .map_err(|_| "size exceeds u64".to_owned())?;
    if value == 0 {
        return Err("size must be greater than zero".into());
    }
    value
        .checked_mul(multiplier)
        .ok_or_else(|| "size exceeds u64".to_owned())
}

pub fn split(input: &Path, chunk_size: u64, output: &Path) -> Result<(u64, usize, String)> {
    let input_file = open_regular(input, "input")?;
    let initial = input_file.metadata()?;
    let total_size = initial.len();
    ensure_new_destination(output)?;
    let parent = output
        .parent()
        .filter(|p| !p.as_os_str().is_empty())
        .ok_or_else(|| Error::Message("output directory must have a parent".into()))?;
    ensure_existing_dir(parent)?;
    let staging = staging_path(
        parent,
        output.file_name().unwrap_or_else(|| OsStr::new("output")),
    );
    fs::create_dir(&staging)?;
    let result = split_into(input_file, input, total_size, chunk_size, &staging);
    match result {
        Ok((chunks, hash)) => {
            let now = fs::metadata(input)?;
            if now.len() != total_size || now.modified().ok() != initial.modified().ok() {
                cleanup_dir(&staging);
                return Err(Error::Message(
                    "input changed while it was being split".into(),
                ));
            }
            let manifest = Manifest {
                format: "binary-splitter".into(),
                version: 1,
                original_name: input
                    .file_name()
                    .and_then(|n| n.to_str())
                    .map(str::to_owned),
                original_size: total_size,
                chunk_size,
                hash_algorithm: "sha256".into(),
                original_sha256: hash.clone(),
                chunks,
            };
            let manifest_path = staging.join("manifest.json");
            let mut writer = BufWriter::new(create_new(&manifest_path)?);
            serde_json::to_writer_pretty(&mut writer, &manifest)?;
            writer.write_all(b"\n")?;
            writer.flush()?;
            drop(writer);
            if let Err(error) = publish(&staging, output) {
                cleanup_dir(&staging);
                return Err(error);
            }
            Ok((total_size, manifest.chunks.len(), hash))
        }
        Err(error) => {
            cleanup_dir(&staging);
            Err(error)
        }
    }
}

fn split_into(
    input: File,
    _input_path: &Path,
    total_size: u64,
    chunk_size: u64,
    staging: &Path,
) -> Result<(Vec<Chunk>, String)> {
    let mut reader = BufReader::new(input);
    let mut whole = Sha256::new();
    let mut buffer = vec![0_u8; BUFFER_SIZE];
    let mut chunks = Vec::new();
    let mut remaining = total_size;
    let mut index = 0_u64;
    while remaining > 0 {
        let target = remaining.min(chunk_size);
        let file_name = chunk_name(index);
        let mut writer = BufWriter::new(create_new(&staging.join(&file_name))?);
        let mut hash = Sha256::new();
        let mut written = 0_u64;
        while written < target {
            let wanted = (target - written).min(buffer.len() as u64) as usize;
            let count = reader.read(&mut buffer[..wanted])?;
            if count == 0 {
                return Err(Error::Message(
                    "input ended unexpectedly while splitting".into(),
                ));
            }
            writer.write_all(&buffer[..count])?;
            hash.update(&buffer[..count]);
            whole.update(&buffer[..count]);
            written += count as u64;
        }
        writer.flush()?;
        chunks.push(Chunk {
            index,
            file: file_name,
            size: written,
            sha256: hex_hash(hash.finalize()),
        });
        remaining -= written;
        index = index
            .checked_add(1)
            .ok_or_else(|| Error::Message("chunk index overflow".into()))?;
    }
    if reader.read(&mut buffer)? != 0 {
        return Err(Error::Message("input grew while it was being split".into()));
    }
    Ok((chunks, hex_hash(whole.finalize())))
}

pub fn join(manifest_path: &Path, output: &Path) -> Result<(u64, usize, String)> {
    let manifest_file = open_regular(manifest_path, "manifest")?;
    let manifest: Manifest = serde_json::from_reader(BufReader::new(manifest_file))?;
    validate_manifest(&manifest)?;
    ensure_new_destination(output)?;
    let parent = output
        .parent()
        .filter(|p| !p.as_os_str().is_empty())
        .ok_or_else(|| Error::Message("output file must have a parent".into()))?;
    ensure_existing_dir(parent)?;
    let staging = staging_path(
        parent,
        output.file_name().unwrap_or_else(|| OsStr::new("output")),
    );
    let result = join_into(
        &manifest,
        manifest_path.parent().unwrap_or_else(|| Path::new(".")),
        &staging,
    );
    match result {
        Ok(()) => {
            if let Err(error) = publish(&staging, output) {
                let _ = fs::remove_file(&staging);
                return Err(error);
            };
            Ok((
                manifest.original_size,
                manifest.chunks.len(),
                manifest.original_sha256,
            ))
        }
        Err(error) => {
            let _ = fs::remove_file(&staging);
            Err(error)
        }
    }
}

fn join_into(manifest: &Manifest, base: &Path, staging: &Path) -> Result<()> {
    let mut output = BufWriter::new(create_new(staging)?);
    let mut whole = Sha256::new();
    let mut total = 0_u64;
    let mut buffer = vec![0_u8; BUFFER_SIZE];
    for chunk in &manifest.chunks {
        let mut reader = BufReader::new(open_regular(&base.join(&chunk.file), "chunk")?);
        let mut hash = Sha256::new();
        let mut size = 0_u64;
        loop {
            let count = reader.read(&mut buffer)?;
            if count == 0 {
                break;
            }
            output.write_all(&buffer[..count])?;
            hash.update(&buffer[..count]);
            whole.update(&buffer[..count]);
            size = size
                .checked_add(count as u64)
                .ok_or_else(|| Error::Message("chunk size overflow".into()))?;
        }
        if size != chunk.size || hex_hash(hash.finalize()) != chunk.sha256 {
            return Err(Error::Message(format!(
                "chunk {} failed size or SHA-256 verification",
                chunk.file
            )));
        }
        total = total
            .checked_add(size)
            .ok_or_else(|| Error::Message("total size overflow".into()))?;
    }
    output.flush()?;
    drop(output);
    if total != manifest.original_size || hex_hash(whole.finalize()) != manifest.original_sha256 {
        return Err(Error::Message(
            "rebuilt output failed size or SHA-256 verification".into(),
        ));
    }
    Ok(())
}

fn validate_manifest(m: &Manifest) -> Result<()> {
    if m.format != "binary-splitter" || m.version != 1 || m.hash_algorithm != "sha256" {
        return Err(Error::Message(
            "unsupported manifest format, version, or hash algorithm".into(),
        ));
    }
    if m.chunk_size == 0 || !valid_hash(&m.original_sha256) {
        return Err(Error::Message(
            "manifest has an invalid chunk size or original SHA-256".into(),
        ));
    }
    let expected_count =
        m.original_size / m.chunk_size + u64::from(!m.original_size.is_multiple_of(m.chunk_size));
    if usize::try_from(expected_count).ok() != Some(m.chunks.len()) {
        return Err(Error::Message(
            "manifest chunk count does not match original size".into(),
        ));
    }
    let mut total = 0_u64;
    for (position, chunk) in m.chunks.iter().enumerate() {
        let index =
            u64::try_from(position).map_err(|_| Error::Message("too many chunks".into()))?;
        let remainder = m.original_size % m.chunk_size;
        let expected_size = if index + 1 < expected_count || remainder == 0 {
            m.chunk_size
        } else {
            remainder
        };
        if chunk.index != index
            || chunk.file != chunk_name(index)
            || chunk.size != expected_size
            || !valid_hash(&chunk.sha256)
        {
            return Err(Error::Message(
                "manifest contains invalid chunk metadata".into(),
            ));
        }
        total = total
            .checked_add(chunk.size)
            .ok_or_else(|| Error::Message("manifest chunk sizes overflow".into()))?;
    }
    if total != m.original_size {
        return Err(Error::Message(
            "manifest chunk sizes do not match original size".into(),
        ));
    }
    Ok(())
}

fn valid_hash(value: &str) -> bool {
    value.len() == 64
        && value
            .bytes()
            .all(|b| b.is_ascii_digit() || (b'a'..=b'f').contains(&b))
}
fn chunk_name(index: u64) -> String {
    format!("chunk-{index:020}.bin")
}
fn hex_hash(bytes: impl AsRef<[u8]>) -> String {
    bytes.as_ref().iter().map(|b| format!("{b:02x}")).collect()
}
fn create_new(path: &Path) -> Result<File> {
    OpenOptions::new()
        .write(true)
        .create_new(true)
        .open(path)
        .map_err(Error::from)
}
fn ensure_existing_dir(path: &Path) -> Result<()> {
    if fs::symlink_metadata(path)?.file_type().is_dir() {
        Ok(())
    } else {
        Err(Error::Message(format!(
            "output parent is not a directory: {}",
            path.display()
        )))
    }
}
fn ensure_new_destination(path: &Path) -> Result<()> {
    match fs::symlink_metadata(path) {
        Ok(_) => Err(Error::Message(format!(
            "destination already exists: {}",
            path.display()
        ))),
        Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(()),
        Err(e) => Err(e.into()),
    }
}
fn open_regular(path: &Path, role: &str) -> Result<File> {
    let metadata = fs::symlink_metadata(path)
        .map_err(|e| Error::Message(format!("cannot inspect {role} {}: {e}", path.display())))?;
    if metadata.file_type().is_symlink() || !metadata.file_type().is_file() {
        return Err(Error::Message(format!(
            "{role} must be a regular non-symlink file: {}",
            path.display()
        )));
    }
    Ok(File::open(path)?)
}
fn staging_path(parent: &Path, name: &OsStr) -> PathBuf {
    let stamp = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap_or_default()
        .as_nanos();
    parent.join(format!(
        ".{}-binary-splitter-{}-{}",
        name.to_string_lossy(),
        std::process::id(),
        stamp + STAGING_COUNTER.fetch_add(1, Ordering::Relaxed) as u128
    ))
}
fn cleanup_dir(path: &Path) {
    let _ = fs::remove_dir_all(path);
}

#[cfg(target_os = "linux")]
fn publish(staging: &Path, destination: &Path) -> Result<()> {
    use std::ffi::CString;
    use std::os::unix::ffi::OsStrExt;
    let old = CString::new(staging.as_os_str().as_bytes())
        .map_err(|_| Error::Message("path contains a NUL byte".into()))?;
    let new = CString::new(destination.as_os_str().as_bytes())
        .map_err(|_| Error::Message("path contains a NUL byte".into()))?;
    let result = unsafe {
        libc::syscall(
            libc::SYS_renameat2,
            libc::AT_FDCWD,
            old.as_ptr(),
            libc::AT_FDCWD,
            new.as_ptr(),
            libc::RENAME_NOREPLACE,
        )
    };
    if result == 0 {
        Ok(())
    } else {
        Err(Error::Message(format!(
            "could not publish without replacing destination {}: {}",
            destination.display(),
            io::Error::last_os_error()
        )))
    }
}
#[cfg(not(target_os = "linux"))]
fn publish(_staging: &Path, _destination: &Path) -> Result<()> {
    Err(Error::Message(
        "safe no-replace publication is unavailable on this platform".into(),
    ))
}
