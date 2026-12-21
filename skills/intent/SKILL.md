---
name: intent
description: Restate what I want and how much I care about each part before planning or building, and carry that intent into every artifact, plan and PR. Use for /intent, and at the start of spec and execute on any non-trivial ask.
argument-hint: [the ask]
model: fable
---

# Intent

Restate what I want before any work.

- **Reply.** Reply with only this, under 10 lines: **goal** in your words, **priorities** ranked must / matters / don't care, the **trade-off** that wins, **out of scope**, and the **least sure** guess with what changes if it is wrong.
- **Skip.** Skip for one-line asks and plain questions.
- **Infer.** Infer the ranking; never ask me to rank. Never parrot the ask. Wait only if the least sure guess would change the approach.
- **Carry.** Carry the intent into all output: an Intent block atop each artifact, two lines per stack PR, `## Intent` after `## Description` in PR bodies, and the winning priority in final reports.
- **Update.** When I correct it, update it everywhere.
