use assert_cmd::Command;
use lc2binary_splitter::parse_size;
use predicates::prelude::*;
use std::fs;
use tempfile::tempdir;

#[test]
fn parses_binary_size_units_and_rejects_invalid_values() {
    assert_eq!(parse_size("64MiB"), Ok(64 * 1024 * 1024));
    assert_eq!(parse_size("1"), Ok(1));
    assert_eq!(parse_size("18446744073709551615"), Ok(u64::MAX));
    assert!(parse_size("0").is_err());
    assert!(parse_size("1MB").is_err());
    assert!(parse_size("18446744073709551616").is_err());
    assert!(parse_size("18446744073709551615KiB").is_err());
}

#[test]
fn round_trips_binary_data_and_writes_canonical_manifest() {
    let temp = tempdir().unwrap();
    let input = temp.path().join("input with spaces.bin");
    let mut bytes: Vec<u8> = (0..=255).collect();
    bytes.extend((0..20_000).map(|i| ((i * 37) % 256) as u8));
    fs::write(&input, &bytes).unwrap();
    let parts = temp.path().join("parts");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "split",
            input.to_str().unwrap(),
            "--chunk-size",
            "1024",
            "--output-dir",
            parts.to_str().unwrap(),
        ])
        .assert()
        .success();
    assert!(parts.join("chunk-00000000000000000000.bin").is_file());
    let manifest: serde_json::Value =
        serde_json::from_slice(&fs::read(parts.join("manifest.json")).unwrap()).unwrap();
    assert_eq!(manifest["chunks"].as_array().unwrap().len(), 20);
    assert_eq!(
        manifest["chunks"][0]["file"],
        "chunk-00000000000000000000.bin"
    );
    let restored = temp.path().join("restored.bin");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "join",
            parts.join("manifest.json").to_str().unwrap(),
            "--output",
            restored.to_str().unwrap(),
        ])
        .assert()
        .success();
    assert_eq!(fs::read(restored).unwrap(), bytes);
}

#[test]
fn empty_file_round_trips_and_corruption_never_publishes() {
    let temp = tempdir().unwrap();
    let input = temp.path().join("empty.bin");
    fs::write(&input, []).unwrap();
    let parts = temp.path().join("empty.parts");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "split",
            input.to_str().unwrap(),
            "--chunk-size",
            "1KiB",
            "--output-dir",
            parts.to_str().unwrap(),
        ])
        .assert()
        .success();
    let output = temp.path().join("empty.out");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "join",
            parts.join("manifest.json").to_str().unwrap(),
            "--output",
            output.to_str().unwrap(),
        ])
        .assert()
        .success();
    assert_eq!(fs::read(output).unwrap(), b"");

    let data = temp.path().join("data.bin");
    fs::write(&data, b"abcdefgh").unwrap();
    let corrupt_parts = temp.path().join("corrupt.parts");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "split",
            data.to_str().unwrap(),
            "--chunk-size",
            "4",
            "--output-dir",
            corrupt_parts.to_str().unwrap(),
        ])
        .assert()
        .success();
    fs::write(
        corrupt_parts.join("chunk-00000000000000000000.bin"),
        b"XXXX",
    )
    .unwrap();
    let corrupt_output = temp.path().join("corrupt.out");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "join",
            corrupt_parts.join("manifest.json").to_str().unwrap(),
            "--output",
            corrupt_output.to_str().unwrap(),
        ])
        .assert()
        .failure()
        .stderr(predicate::str::contains("verification"));
    assert!(!corrupt_output.exists());
}

#[test]
fn rejects_invalid_manifests_without_publishing_output() {
    let temp = tempdir().unwrap();
    let input = temp.path().join("source.bin");
    fs::write(&input, b"binary manifest validation fixture").unwrap();
    let parts = temp.path().join("parts");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "split",
            input.to_str().unwrap(),
            "--chunk-size",
            "8",
            "--output-dir",
            parts.to_str().unwrap(),
        ])
        .assert()
        .success();

    let manifest_path = parts.join("manifest.json");
    let valid_manifest = fs::read(&manifest_path).unwrap();
    fs::write(&manifest_path, b"{ not valid JSON").unwrap();
    let malformed_output = temp.path().join("malformed.out");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "join",
            manifest_path.to_str().unwrap(),
            "--output",
            malformed_output.to_str().unwrap(),
        ])
        .assert()
        .failure()
        .stderr(predicate::str::contains("JSON error"));
    assert!(!malformed_output.exists());

    let mut manifest: serde_json::Value = serde_json::from_slice(&valid_manifest).unwrap();
    manifest["chunks"][0]["index"] = serde_json::json!(1);
    fs::write(&manifest_path, serde_json::to_vec(&manifest).unwrap()).unwrap();
    let invalid_output = temp.path().join("invalid.out");
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "join",
            manifest_path.to_str().unwrap(),
            "--output",
            invalid_output.to_str().unwrap(),
        ])
        .assert()
        .failure()
        .stderr(predicate::str::contains("invalid chunk metadata"));
    assert!(!invalid_output.exists());
}

#[test]
fn rejects_existing_output_and_invalid_cli_size() {
    let temp = tempdir().unwrap();
    let input = temp.path().join("data");
    fs::write(&input, b"x").unwrap();
    let parts = temp.path().join("parts");
    fs::create_dir(&parts).unwrap();
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "split",
            input.to_str().unwrap(),
            "--chunk-size",
            "1",
            "--output-dir",
            parts.to_str().unwrap(),
        ])
        .assert()
        .code(1)
        .stderr(predicate::str::contains("already exists"));
    Command::cargo_bin("lc2binary-splitter")
        .unwrap()
        .args([
            "split",
            input.to_str().unwrap(),
            "--chunk-size",
            "0",
            "--output-dir",
            temp.path().join("new").to_str().unwrap(),
        ])
        .assert()
        .code(2);
}
