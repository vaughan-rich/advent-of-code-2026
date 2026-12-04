# Advent of Code 2026 in Rust

My solutions to [Advent of Code 2026](https://adventofcode.com/2026).

I'm using this as an opportunity to learn Rust, restricting Claude Code's involvement to just being a 'Rust tutor', and not allowing it to contribute to any of my solutions.

## The rules

1. **I write all the solution code and tests.** Claude doesn't write, edit, complete or fix anything in `src/`, and that includes parsing the input.
2. **No spoilers.** I don't read other people's solutions, and Claude doesn't suggest an approach unless I ask for a hint.
3. **Rust questions are fair game, strategy isn't.** Claude can explain syntax, the standard library, ownership and compiler errors, using examples unrelated to the puzzle.
4. **Compiler errors get explained, not fixed.** I write the fix myself.
5. **Hints come one rung at a time**, and I keep a private log of when I use them.
6. **Reviews and comparisons come only after both stars.**
7. **I log any exception to these rules** in my private notes for that day.
8. **I work test-first.** The puzzle's example answer is my first failing test.

## Progress

One ⭐ per part solved.

| Day | Stars | Solution |
| --: | :---: | -------- |
| 1   |       |          |
| 2   |       |          |
| 3   |       |          |
| 4   |       |          |
| 5   |       |          |
| 6   |       |          |
| 7   |       |          |
| 8   |       |          |
| 9   |       |          |
| 10  |       |          |
| 11  |       |          |
| 12  |       |          |

## How I use Claude Code here

- **`/hint [day] [part]`** gives me the next rung of a hint ladder (nudge, category, technique, outline), one rung at a time and never with code.
- **`/explain [error, concept or file:line]`** explains a Rust error or concept with a tiny unrelated example and a docs link, without fixing my code.
- **`/review [day]`** asks me to paste the puzzle, runs Clippy, the tests and a timed release run once I have both stars, then gives up to five points of feedback and one refactoring exercise.
- **`/compare [day]`** has Claude solve the puzzle independently once I have both stars, then compare its approach, complexity and idioms with mine.
- **The `src/` lock:** `.claude/settings.json` stops Claude Code's file-editing tools from touching `src/` or my daily notes. `CLAUDE.md` covers the rest.

## Running a day

```sh
./scripts/new-day.sh 3             # set up day 3
cargo test --bin day03             # run the tests
cargo test --bin day03 parse       # run only the tests with "parse" in their name
cargo run --release --bin day03    # solve with the real input, timing each part
```

If the `AOC_SESSION` environment variable holds your adventofcode.com session cookie, `new-day.sh` downloads your input too (once). To find the cookie, open your browser's dev tools on adventofcode.com and look under Application, then Cookies. Set `AOC_CONTACT` to an email address so that the download's User-Agent says who you are.

## Layout

```
.
├── Cargo.toml          one package, no dependencies
├── src/
│   ├── lib.rs          input loading only
│   └── bin/dayNN.rs    one file per day: solution and tests
├── templates/day.rs    the template for each day
├── scripts/new-day.sh  sets up a new day
├── notes/
│   ├── TEMPLATE.md     the daily notes template
│   └── dayNN.md        my private notes for each day (gitignored)
├── inputs/             puzzle inputs and examples (gitignored)
└── .claude/            Claude Code settings and skills
```

## New-day checklist

1. The puzzle unlocks at 05:00 UK time. Run `./scripts/new-day.sh N`.
2. Read the puzzle and paste the example into `inputs/dayNN.example.txt`. If the input wasn't downloaded, save it to `inputs/dayNN.txt`.
3. **Red:** put the example's answer into `part1_example` and run `cargo test --bin dayNN`. Watch it fail.
4. **Green:** write `part1` until the test passes. Test-drive any helper functions too, with small inputs I make up.
5. Run `cargo run --release --bin dayNN` and submit the answer.
6. Add the ⭐ and the solution link to the Progress table, and commit.
7. For part 2, delete the `#[ignore]` line above `part2_example` and repeat steps 3 to 6.
8. After both stars, run `/review` and `/compare` and write up what I learned in my notes.

### Commit habit

- **One commit per star, solution code only:** `day03: part 1`, then `day03: part 2`. Update the Progress table in the same commit.
- **After a review, optionally `day03: refactor`**, once the tests pass again.
- **Never commit** work in progress, puzzle inputs or daily notes. Inputs and notes are gitignored.

## Puzzle inputs

This repo doesn't include puzzle inputs or puzzle text, and that includes the examples. The creator of Advent of Code [asks people not to publish them](https://adventofcode.com/2026/about), so `inputs/` is gitignored and the tests read their examples from it. To run these solutions, use your own input.
