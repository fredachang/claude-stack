---
name: execute
description: My engineering principles and code preferences. Load before writing, changing or reviewing code in any repo, and for /execute.
argument-hint: [what to build]
---

# Execute

How I want code written. The repo's own rules (`CLAUDE.md`, `AGENTS.md`, lint) win where they differ. The codebase is the pattern source: read neighbouring files before writing, and let lint decide style.

## Working

- **Restate first.** For anything beyond a small fix, follow the `intent` skill before writing code. When building from a plan, the PR's intent in the plan is the restatement.
- **Build only what was asked.** No drive-by refactors or extra features. Raise them separately.
- **Data shape first.** Name the types, tables or state, then write the logic.
- **Subtract before you add.** Remove dead code, obsolete paths and redundant guards before building on them. Build for observed use, not speculative cases.
- **Fix root causes.** Reproduce and trace a failure before changing code. A guard that hides the symptom is not a fix.
- **Prove it works.** A green build is not the feature working. Drive the real path and check its side effects.
- **Test by the rules.** When you add or change a test, follow the Rules section of the `test` skill. Do not run its Steps: a review of other tests is a separate request.
- **Finish with the gates.** Run the repo's typecheck, lint and tests before saying it is done, and report what failed.

## Structure

- **Minimize reader load.** A new reader should answer "where does X come from?" and "what can change X?" in 30 seconds. Prefer locals to fields, returns to mutations, derived values to synced ones.
- **Keep simple logic inline.** Extract a function only when the logic branches or loops, deserves its own test, is a business rule that must stay identical everywhere, or repeats more than three times. Inline one-line helpers with one caller.
- **Model the domain.** Repeated rules live in one structure: a discriminated union, a lookup table, a state machine. Not conditionals spread across files.
- **Make illegal states unrepresentable.** A union instead of optional fields that only make sense together. No second boolean that must stay in sync with the first.
- **Validate at the boundary.** Parse external data where it enters, then trust the types inside.
- **Keep the caller's decision visible.** No default parameter that picks a lifecycle state, an auth scope or whether something persists. Defaults are for mechanics, such as page size.

## Naming

- **Names carry the domain noun.** `skippedQuestion`, not `skipped`. `invoice`, not `data`, `result`, `item` or `payload`.
- **Use the domain's words, one per concept.** If the code says question, never item, record or card.
- **Functions start with a plain verb.**

  | Verb | Means |
  | --- | --- |
  | `get` | Returns one thing that must exist. Throws when it does not. |
  | `find` | Returns one thing or nothing. |
  | `list` | Returns many. |
  | `create` | Builds a new value in memory. |
  | `insert` / `update` / `upsert` / `delete` | Row writes. |

  When the repo consistently uses another verb, follow the repo.
- **No vague verbs.** `process`, `handle` (outside event handlers), `sync`, `resolve`, `ensure`, `prepare`, `manage`: name the actual action.
- **No vague types.** `InvoiceTableProps`, not `Props`. No `Manager`, `Helper`, `Utils`, `Data`, `Info`.
- **Booleans read as facts.** `isPaid`, `hasRefund`, `canEdit`.
- **Units in names.** `_MS`, `_BYTES`, `_CENTS`.
- **Spell words out.** `patient`, not `pt`.
- **Detail matches reach.** An exported function gets the full name. A local handler can stay short.

## Comments

Code explains itself. A comment that names a block becomes a named variable. One that explains a value becomes a named constant. One that warns of an edge case becomes a type or a test. Keep a comment only for a why the code cannot carry, in one line. Tool directives such as `eslint-disable` and `@ts-expect-error` stay.

## Reporting

Say what you built, which tests you added, changed or dropped against the plan, which priority won each trade-off, what you left out on purpose, any place you deviated from the plan and why, and the gate results. Short.
