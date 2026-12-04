#!/usr/bin/env bash
#
# Set up a new Advent of Code day.
#
#   ./scripts/new-day.sh N        (N is a day from 1 to 12)
#
# Creates src/bin/dayNN.rs, notes/dayNN.md and an empty inputs/dayNN.example.txt.
# If AOC_SESSION is set, it also downloads your input to inputs/dayNN.txt.
# It never overwrites a file that already exists.

set -euo pipefail

YEAR=2026

# Advent of Code asks automated tools to identify themselves in the User-Agent,
# with a link to the code and a way to contact the author.
REPO_URL="https://github.com/vaughan-rich/advent-of-code-2026"
CONTACT="${AOC_CONTACT:-you@example.com}" # set AOC_CONTACT in your shell profile
USER_AGENT="${REPO_URL} by ${CONTACT}"

usage() {
    echo "usage: $0 N   (N is a day from 1 to 12)" >&2
    exit 1
}

[[ $# -eq 1 && $1 =~ ^[0-9]+$ ]] || usage
day=$((10#$1)) # 10# stops bash reading "08" as octal
((day >= 1 && day <= 12)) || usage
dd=$(printf '%02d' "$day")

# Run from the repo root, wherever the script was called from.
cd "$(dirname "${BASH_SOURCE[0]}")/.."

bin="src/bin/day${dd}.rs"
notes="notes/day${dd}.md"
example="inputs/day${dd}.example.txt"
input="inputs/day${dd}.txt"

# Copies a template to a new file, swapping __DAY__ for the day number.
# (__DAY__ is a plain identifier, so format-on-save leaves the template alone.)
from_template() {
    local template=$1 target=$2
    if [[ -e $target ]]; then
        echo "  exists   $target (left alone)"
    else
        mkdir -p "$(dirname "$target")"
        sed "s/__DAY__/${day}/g" "$template" >"$target"
        echo "  created  $target"
    fi
}

echo "Day ${day}:"
from_template templates/day.rs "$bin"
from_template notes/TEMPLATE.md "$notes"

mkdir -p inputs
if [[ -e $example ]]; then
    echo "  exists   $example (left alone)"
else
    : >"$example"
    echo "  created  $example (empty: paste the example into it)"
fi

if [[ -e $input ]]; then
    echo "  exists   $input (already downloaded, so not fetched again)"
elif [[ -n ${AOC_SESSION:-} ]]; then
    if [[ $USER_AGENT == *OWNER* || $USER_AGENT == *example.com* ]]; then
        echo "  warning  the User-Agent still has a placeholder: $USER_AGENT" >&2
    fi
    # Download to a temporary file first, so a failed download leaves nothing
    # behind and the next run tries again.
    tmp=$(mktemp)
    trap 'rm -f "$tmp"' EXIT
    # The cookie goes in on stdin (--header @-) so it doesn't show up in `ps`.
    if printf 'Cookie: session=%s\n' "$AOC_SESSION" |
        curl --fail --silent --show-error \
            --header @- \
            --user-agent "$USER_AGENT" \
            --output "$tmp" \
            "https://adventofcode.com/${YEAR}/day/${day}/input"; then
        mv "$tmp" "$input"
        echo "  created  $input (downloaded)"
    else
        echo "  failed   $input: check AOC_SESSION, and that day ${day} has unlocked (05:00 UK)" >&2
    fi
else
    echo "  skipped  $input (AOC_SESSION isn't set, so save your input there by hand)"
fi

cat <<EOF

Next steps:
  1. Read the puzzle: https://adventofcode.com/${YEAR}/day/${day}
  2. Paste the example into ${example}
  3. Put the example's answer into part1_example in ${bin}
  4. cargo test --bin day${dd}
  5. cargo run --release --bin day${dd}
EOF
