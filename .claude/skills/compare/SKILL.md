---
name: compare
description: Once I have both stars, write an independent solution in chat and compare it with mine.
argument-hint: "[day]"
disable-model-invocation: true
---

# /compare: your solution against mine

Day: `$ARGUMENTS`. If it's missing, ask which day. Below, `NN` is the zero-padded day.

## 1. Check I've earned it

Read the Progress table in `README.md`. If that day's row doesn't show two stars (⭐⭐), **stop and ask me** whether I've finished.

## 2. Get the puzzle

Ask me to paste **both parts** of the puzzle text. Don't fetch it. **Don't save the puzzle text anywhere**: not in the repo, not in scratch files.

## 3. Solve it independently first

The order matters, so that your solution isn't anchored to mine:

- **Don't open `src/bin/dayNN.rs` or `notes/dayNN.md` yet.**
- Write your own idiomatic Rust solution to both parts, using only the standard library.
- **Show it in the chat only. Don't save it to the repo or anywhere else.**
- Note its time and space complexity.

## 4. Then read mine and compare

Read `src/bin/dayNN.rs` (and `notes/dayNN.md` for my reasoning), then compare:

- **Our approaches:** same idea or different? What did each of us notice about the input?
- **Complexity:** time and space for each, and whether it matters at this input size.
- **Rust idioms worth borrowing:** specific constructs from your version that I could use, tied to my learning list in CLAUDE.md.
- **Where mine is better:** be honest and specific. There's usually something.

Don't edit my code.

## 5. Finish

Ask me **what I'm taking away from this**, so I can write it in my notes under "After both stars".
