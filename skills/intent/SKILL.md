---
name: intent
description: Restate what I want and how much I care about each part before planning or building, and carry that intent into every artifact, plan and PR. Use for /intent, and at the start of spec and execute on any non-trivial ask.
argument-hint: [the ask]
model: fable
---

# Intent

Before any work, reply with this and nothing else. Under 10 lines.

- **Goal.** The outcome I want, in one sentence, in your words, not mine.
- **Priorities.** The aspects of the ask, ranked. Mark each: must / matters / don't care.
- **Trade-off.** Where two priorities conflict, which one you will let win.
- **Out of scope.** What you will not touch.
- **Least sure.** The one guess most likely to be wrong, and what you would do differently if it is.

## In what you produce

The intent I confirmed, or did not correct, travels with the work. Anything I or a reviewer will read states it at the top, before the detail.

- **A plan, whiteboard or other artifact** has an **Intent** block before the detail: the goal and the ranked priorities. In a `/spec` plan it follows the Context block, so the reader sees what was found before what was decided.
- **Each PR in a stack** has its own **Intent**: the part of the goal this PR delivers, the priority that governs it, and what it deliberately does not care about. Two lines at most.
- **A PR description** opens with `## Intent`, copied from the plan and corrected if the build changed it. When the plan gives the PR a Description, `## Description` comes first, copied the same way, and `## Intent` follows it.
- **A final report** says which priority won each trade-off.

A PR's intent is not its title and not its change list. It answers "what am I trying to get, and what would make this PR wrong even if it works?"

## Rules

- Infer the ranking from my wording, the repo and past feedback. Do not ask me to rank things.
- Never parrot the ask back. If the restatement tells me nothing new, the guess under "Least sure" is too safe.
- Stop and wait only when "Least sure" would change the approach. Otherwise carry on and I will interrupt.
- When I correct the intent, update it everywhere it is already written.
- Skip for one-line asks and plain questions.
