# Advent of Code 2026 in Rust

My solutions to [Advent of Code 2026](https://adventofcode.com/2026): 12 puzzles, two parts each, from 1 to 12 December.

I'm writing every line by hand to learn Rust. I use AI for most of my code at work, so this project is deliberately the opposite. Claude Code is my Rust tutor here, not my pair programmer.

## The rules

1. **I write all the solution code.** Claude doesn't write, edit, complete or fix anything in `src/`, and that includes parsing the input.
2. **No spoilers.** I don't read other people's solutions, and Claude doesn't suggest an approach unless I ask for a hint.
3. **Rust questions are fair game, strategy isn't.** Claude can explain syntax, the standard library, ownership and compiler errors, using examples unrelated to the puzzle.
4. **Compiler errors get explained, not fixed.** I write the fix myself.
5. **Hints come one rung at a time**, and I log every one I use.
6. **Reviews and comparisons come only after both stars.**
7. **I log any exception to these rules** in that day's notes.
8. **The notes are my own writing.**

## Progress

Add a ⭐ for each part solved. Under "Hints used", write the rung for each part, or "none".

| Day | Stars | Hints used | Notes |
| --: | :---: | ---------- | ----- |
| 1   |       |            | [Day 1](notes/day01.md) |
| 2   |       |            | [Day 2](notes/day02.md) |
| 3   |       |            | [Day 3](notes/day03.md) |
| 4   |       |            | [Day 4](notes/day04.md) |
| 5   |       |            | [Day 5](notes/day05.md) |
| 6   |       |            | [Day 6](notes/day06.md) |
| 7   |       |            | [Day 7](notes/day07.md) |
| 8   |       |            | [Day 8](notes/day08.md) |
| 9   |       |            | [Day 9](notes/day09.md) |
| 10  |       |            | [Day 10](notes/day10.md) |
| 11  |       |            | [Day 11](notes/day11.md) |
| 12  |       |            | [Day 12](notes/day12.md) |

## How I use Claude Code here

- **`/hint [day] [part]`** gives me the next rung of a hint ladder (nudge, category, technique, outline), one rung at a time and never with code.
- **`/explain [error, concept or file:line]`** explains a Rust error or concept with a tiny unrelated example and a docs link, without fixing my code.
- **`/review [day]`** runs Clippy, the tests and a timed release run once I have both stars, then gives up to five points of feedback and one refactoring exercise.
- **`/compare [day]`** has Claude solve the puzzle independently once I have both stars, then compare its approach, complexity and idioms with mine.
- **The `src/` lock:** `.claude/settings.json` stops Claude Code's file-editing tools from touching `src/` or my daily notes. `CLAUDE.md` covers the rest.

## Running a day

```sh
./scripts/new-day.sh 3             # set up day 3
cargo test --bin day03             # run the example tests
cargo run --release --bin day03    # solve with the real input, timing each part
```

If the `AOC_SESSION` environment variable holds your adventofcode.com session cookie, `new-day.sh` downloads your input too (once). To find the cookie, open your browser's dev tools on adventofcode.com and look under Application, then Cookies. Set `AOC_CONTACT` to an email address so that the download's User-Agent says who you are.

## Layout

```
.
├── Cargo.toml          one package, no dependencies
├── src/
│   ├── lib.rs          input loading only
│   └── bin/dayNN.rs    one file per day
├── templates/day.rs    the template for each day
├── scripts/new-day.sh  sets up a new day
├── notes/
│   ├── TEMPLATE.md     the daily notes template
│   └── dayNN.md        my notes for each day
├── inputs/             puzzle inputs and examples (gitignored)
└── .claude/            Claude Code settings and skills
```

## New-day checklist

1. The puzzle unlocks at 05:00 UK time. Run `./scripts/new-day.sh N`.
2. Read the puzzle and paste the example into `inputs/dayNN.example.txt`. If the input wasn't downloaded, save it to `inputs/dayNN.txt`.
3. Put the example's answer into `part1_example`, then write `part1` until `cargo test --bin dayNN` passes.
4. Run `cargo run --release --bin dayNN` and submit the answer.
5. Do the same for part 2.
6. Update the Progress table and write up `notes/dayNN.md`.
7. After both stars, run `/review` and `/compare` and add what I learned to the notes.

### Commit habit

- **One commit per star:** `day03: part 1`, then `day03: part 2`. Update the Progress table in the same commit.
- **One notes commit after the review:** `day03: notes`.

## Puzzle inputs

This repo doesn't include puzzle inputs or puzzle text. The creator of Advent of Code [asks people not to publish them](https://adventofcode.com/2026/about), so `inputs/` is gitignored. To run these solutions, use your own input.
