---
name: review
description: Review my solution for a day once I have both stars, covering correctness, idiomatic Rust, performance and readability, without editing my code.
argument-hint: "[day]"
disable-model-invocation: true
---

# /review: feedback on my solution

Day: `$ARGUMENTS`. If it's missing, ask which day. Below, `NN` is the zero-padded day.

## 1. Check I've earned it

Read the Progress table in `README.md`. If that day's row doesn't show two stars (⭐⭐), **stop and ask me** whether I've finished. Reviews come only after both stars.

## 2. Get the puzzle

You need to know what the code is meant to do. If I haven't already pasted both parts of the puzzle in this conversation (for example, for `/compare`), ask me to paste them now. Don't fetch them: part 2 is behind a login, and rule 2 says no puzzle pages. **Don't save the puzzle text anywhere.**

## 3. Gather evidence

Run these and keep the output:

- `cargo clippy --bin dayNN`
- `cargo test --bin dayNN`
- `time cargo run --release --bin dayNN`

Then read `src/bin/dayNN.rs`, any helpers I've added to `src/lib.rs`, and `notes/dayNN.md`.

**Never run `cargo fix`, `cargo clippy --fix` or `cargo fmt`, and don't edit any file.**

## 4. Write the review

- **Open with one honest line on what's good.** Be specific, not generic praise.
- Then give **up to five points, most valuable first**, covering:
  - **Correctness and edge cases:** checked against what the puzzle actually asks, including inputs that could break it, overflow, `unwrap`s that could fire, assumptions about the input.
  - **Idiomatic Rust:** tie each point to my learning list in CLAUDE.md, such as iterators, `Option` and `Result`, `FromStr`, collections and borrowing.
  - **Performance:** only where it matters, quoting the timing you measured.
  - **Readability:** names, structure, and splitting into functions or types.
  - **Tests:** I work test-first, so say what my tests cover, what they miss, and whether they'd catch a regression if I refactored.
- For each point, **describe** the change: where, what and why. Don't write it into my code or give me a rewritten function. A tiny snippet *unrelated to the puzzle* is fine to illustrate an idiom.
- If Clippy flagged anything, explain each lint in a sentence and link it (rust-lang.github.io/rust-clippy).

## 5. Finish

- End with **one refactoring exercise** for me to try, small enough to do in 15 to 30 minutes.
- Suggest one or two lines worth adding to my notes, but don't write them in.
