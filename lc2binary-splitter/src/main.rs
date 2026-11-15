use lc2binary_splitter::{join, parse_size, split};
use clap::{Parser, Subcommand};
use std::path::PathBuf;

#[derive(Debug, Parser)]
#[command(
    name = "lc2binary-splitter",
    version,
    about = "Split and rebuild binary files with SHA-256 verification"
)]
struct Cli {
    #[command(subcommand)]
    command: Command,
}

#[derive(Debug, Subcommand)]
enum Command {
    /// Split INPUT into an ordered chunk directory.
    Split {
        input: PathBuf,
        #[arg(long, value_parser = parse_size)]
        chunk_size: u64,
        #[arg(long)]
        output_dir: PathBuf,
    },
    /// Rebuild a file from MANIFEST and its chunks.
    Join {
        manifest: PathBuf,
        #[arg(long)]
        output: PathBuf,
    },
}

fn main() {
    let title = "lc2binary-splitter";   
    let version = 1.0;   
    println!("{title} v.{version}");
    let cli = Cli::parse();
    let result = match cli.command {
        Command::Split {
            input,
            chunk_size,
            output_dir,
        } => split(&input, chunk_size, &output_dir)
            .map(|(bytes, chunks, hash)| (output_dir, bytes, chunks, hash)),
        Command::Join { manifest, output } => {
            join(&manifest, &output).map(|(bytes, chunks, hash)| (output, bytes, chunks, hash))
        }
    };
    match result {
        Ok((destination, bytes, chunks, hash)) => println!(
            "created {} ({} bytes, {} chunks, sha256 {})",
            destination.display(),
            bytes,
            chunks,
            hash
        ),
        Err(error) => {
            eprintln!("error: {error}");
            std::process::exit(1);
        }
    }
}
