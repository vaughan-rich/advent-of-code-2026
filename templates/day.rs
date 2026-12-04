//! Advent of Code 2026, day __DAY__: https://adventofcode.com/2026/day/__DAY__

use std::time::Instant;

const DAY: u8 = __DAY__;

// Both parts return u64 to start with. Change the return type (and the test
// values) if a puzzle needs something else, such as i64 or String.
fn part1(input: &str) -> u64 {
    todo!()
}

fn part2(input: &str) -> u64 {
    todo!()
}

fn main() {
    let input = aoc::read_input(DAY, false);

    let start = Instant::now();
    let answer = part1(&input);
    println!("Part 1: {answer}  ({:.2?})", start.elapsed());

    let start = Instant::now();
    let answer = part2(&input);
    println!("Part 2: {answer}  ({:.2?})", start.elapsed());
}

#[cfg(test)]
mod tests {
    use super::*;

    // Test first: write a failing test, then the code that makes it pass.
    // Add your own small tests here as you go, using inputs you make up.

    #[test]
    fn part1_example() {
        let input = aoc::read_input(DAY, true);
        // Replace 0 with the example's answer from the puzzle text.
        assert_eq!(part1(&input), 0);
    }

    #[test]
    #[ignore = "remove this line when you start part 2"]
    fn part2_example() {
        let input = aoc::read_input(DAY, true);
        // Replace 0 with the example's answer from part 2 of the puzzle.
        assert_eq!(part2(&input), 0);
    }
}
