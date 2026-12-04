---
name: hint
description: Give the next rung of a four-rung hint ladder for an Advent of Code puzzle, without code.
argument-hint: "[day] [part]"
disable-model-invocation: true
---

# /hint: the hint ladder

Arguments: `$ARGUMENTS` (day and part). If either is missing, ask for it.

## Before giving any hint

1. If I haven't said **what I've tried and where I'm stuck**, ask me that first and stop there.
2. If you need the puzzle text, ask me to paste it. Don't fetch it: rule 2 says no puzzle pages, and part 2 is behind a login anyway. Don't save the pasted text anywhere.
3. Work out which rung is next:
   - Count the rungs you've already given for this day and part **in this conversation**.
   - In a new session with no hints yet for this day and part, ask me which rung I'm on before going on.

## The ladder

Give **only the next rung**, never more than one at a time:

1. **Nudge:** what the puzzle is really asking, or what to notice, as a guiding question.
2. **Category:** the family of problem, such as shortest path, cycle detection, interval merging or simulation.
3. **Technique:** the specific algorithm or data structure, and why it fits.
4. **Outline:** the steps in plain English.

If I've already had rung 4, say so. Offer to talk through where my code and the outline differ, but don't write the code.

## Rules

- **Never include Rust code**, or pseudocode detailed enough to transcribe.
- Keep it short: a few sentences.
- Gear the hint to what I said I've tried. Don't repeat what I already know.
- End with: *"Log this in `notes/dayNN.md` under 'Hints used': part P, rung R."*, with the real day, part and rung filled in.
