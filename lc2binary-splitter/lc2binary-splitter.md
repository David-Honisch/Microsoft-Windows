# lc2binary-splitter

`lc2binary-splitter` splits a regular binary file into SHA-256-verified chunks and rebuilds it without loading the source or chunks into memory at once.

```sh
lc2binary-splitter split ./archive.bin --chunk-size 64MiB --output-dir ./archive.parts
lc2binary-splitter join ./archive.parts/manifest.json --output ./archive-restored.bin
```

`SIZE` is a positive raw decimal byte count or uses `KiB`, `MiB`, `GiB`, or `TiB` binary suffixes. Both output paths must be new and their parent must already exist. The tool never overwrites destinations.

The split output has a pretty-printed `manifest.json` and canonical names such as `chunk-00000000000000000000.bin`. Join verifies every listed chunk and the final SHA-256 before atomically publishing the output. On Linux it uses `renameat2(..., RENAME_NOREPLACE)` for no-clobber publication; platforms without an equivalent implementation fail safely at publication.

## Checks

```sh
cargo fmt --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test --all-targets
```

The implementation uses a fixed 1 MiB I/O buffer. For a manual counter/streaming smoke test beyond 4 GiB, use a sparse input only if the filesystem preserves the desired semantics, or generate it and run:

```sh
lc2binary-splitter split large.bin --chunk-size 1GiB --output-dir large.parts
lc2binary-splitter join large.parts/manifest.json --output rebuilt.bin
cmp large.bin rebuilt.bin
```
