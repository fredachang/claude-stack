---
name: execute
description: My engineering principles and code preferences. Load before writing, changing or reviewing code in any repo, and for /execute.
argument-hint: [what to build]
---

# Execute

How I want code written. Repo rules (`CLAUDE.md`, `AGENTS.md`, lint) win. Follow the patterns of neighbouring files.

- **Scope.** For non-trivial work, follow `intent` first. Build only what was asked. Remove dead code before you build on it.
- **Design.** Data shape first. Fix root causes, not symptoms. Make illegal states unrepresentable, validate at the boundary, and never default auth, lifecycle or persistence.
- **Readability.** Prefer locals, returns and derived values. Inline simple logic; extract only logic that branches, needs a test or repeats. Comments only for a one-line why.
- **Naming.** Domain nouns, one word per concept, no abbreviations or `Data`/`Utils`/`Props`. `get` must exist, `find` may not, `list` returns many; never `process`, `handle`, `sync`, `ensure`, `manage`. Booleans as facts (`isPaid`), units in names (`_MS`).
- **Done.** Follow the `test` skill's E2E and Unit rules. Drive the real path, then run typecheck, lint and tests. Report what you built, test changes, trade-offs, omissions, deviations and gate results.
