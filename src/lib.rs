//! Shared code for every day's binary.
//!
//! On purpose, this only loads input files. Puzzle helpers (grids, parsing and
//! so on) are Rich's to write.

use std::fs;
use std::path::Path;

/// Reads the puzzle input for `day`, or its example input when `example` is `true`.
///
/// For day 1 that's `inputs/day01.txt` or `inputs/day01.example.txt`. The path
/// starts from `CARGO_MANIFEST_DIR`, the folder that holds `Cargo.toml`, so it
/// works whichever directory you run `cargo` from.
///
/// # Panics
///
/// Panics, naming the file, if it's missing, can't be read or is empty.
pub fn read_input(day: u8, example: bool) -> String {
    let suffix = if example { ".example" } else { "" };
    let path = Path::new(env!("CARGO_MANIFEST_DIR"))
        .join("inputs")
        .join(format!("day{day:02}{suffix}.txt"));

    let contents = fs::read_to_string(&path)
        .unwrap_or_else(|err| panic!("couldn't read {}: {err}", path.display()));

    assert!(
        !contents.trim().is_empty(),
        "{} is empty: paste the input into it",
        path.display()
    );

    contents
}
