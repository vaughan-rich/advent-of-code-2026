---
name: explain
description: Explain a Rust compiler error, concept or line of code, with a tiny unrelated example and a docs link, without fixing my code.
argument-hint: "[error, concept or file:line]"
disable-model-invocation: true
---

# /explain: Rust explainer

Explain: `$ARGUMENTS`

If that's empty, ask what I'd like explained.

## Shape of the answer

1. **What it means:** in plain words. For a compiler error, translate the message and name the concept behind it, such as borrowing, lifetimes or trait bounds.
2. **Why Rust works this way:** the design reason, such as memory safety, no hidden costs or explicit errors. Compare with another mainstream language if that helps.
3. **A tiny example:** about 10 lines at most, **unrelated to the current puzzle** (words, shapes, bank accounts and so on). If it's an error, show it happening and then not happening.
4. **Docs link:** the most relevant part of the Rust Book (doc.rust-lang.org/book), Rust by Example, the std docs or the compiler error index (doc.rust-lang.org/error_codes/EXXXX.html).
5. **Try this:** end with one short nudge for me to try.

## If it's about my code

- Read the file and point at the exact line, as `src/bin/dayNN.rs:LINE`.
- Explain what's wrong there, but **don't write the fix** and don't edit anything.
- If the fix is pure syntax with no logic in it, and I've already had a go, you can show the corrected line (CLAUDE.md rule 4).
- Don't comment on my puzzle strategy. That's what `/hint` is for.

Keep the whole answer short. I'll ask if I want more.
