---
name: execute
description: My engineering principles and code preferences. Load before writing, changing or reviewing code in any repo, and for /execute.
argument-hint: [what to build]
---

# Execute

How I want code written. The repo's own rules (`CLAUDE.md`, `AGENTS.md`, lint) win where they differ. The codebase is the pattern source: read neighbouring files before writing, and let lint decide style.

## Working

- **Build only what was asked.** No drive-by refactors or extra features. Raise them separately.
- **Data shape first.** Name the types, tables or state, then write the logic.
- **Subtract before you add.** Remove dead code, obsolete paths and redundant guards before building on them. Build for observed use, not speculative cases.
- **Fix root causes.** Reproduce and trace a failure before changing code. A guard that hides the symptom is not a fix.
- **Prove it works.** A green build is not the feature working. Drive the real path and check its side effects.
- **Finish with the gates.** Run the repo's typecheck, lint and tests before saying it is done, and report what failed.

## Tests

- **Few tests, each earning its place.** A test exists because its failure would mean a user-visible break. Not to cover a line or a branch.
- **Happy path end to end first.** One test that drives the feature through its real entry point (route, action, UI) and asserts what a caller can observe. Use the repo's highest-level harness that runs in the gates.
- **Unit tests only for critical functions.** Critical means a wrong answer costs money, leaks data, corrupts state, or the logic has enough branches that the end to end test cannot reach them: auth and permission checks, billing maths, parsers at the boundary, state machines.
- **Skip the rest.** No tests for glue, pass-through wrappers, simple getters, framework behaviour, or things the types already guarantee. No test that only asserts a mock was called.
- **A bug fix gets one test** that fails before the fix, at the level the bug was observed.

## Structure

- **Minimize reader load.** A new reader should answer "where does X come from?" and "what can change X?" in 30 seconds. Prefer locals to fields, returns to mutations, derived values to synced ones.
- **Keep simple logic inline.** Extract a function only when the logic branches or loops, is critical enough to unit test, is a business rule that must stay identical everywhere, or repeats more than three times. Inline one-line helpers with one caller.
- **Model the domain.** Repeated rules live in one structure: a discriminated union, a lookup table, a state machine. Not conditionals spread across files.
- **Make illegal states unrepresentable.** A union instead of optional fields that only make sense together. No second boolean that must stay in sync with the first.
- **Validate at the boundary.** Parse external data where it enters, then trust the types inside.
- **Keep the caller's decision visible.** No default parameter that picks a lifecycle state, an auth scope or whether something persists. Defaults are for mechanics, such as page size.

## Components

- **Use the library's component.** Check the repo's own UI package first, then the installed component library. Build from scratch only when neither has it, and say so in the report. Do not add a new library without asking.
- **A variant wraps, never forks.** When the library component needs a specific look or behaviour, style it at the call site through its props. Make a custom component on the second use, and build it on top of the library component so it keeps the library's accessibility and theming.
- **Use the repo's icon library.** Take icons from the one the repo already uses. No second icon library and no hand-drawn SVGs.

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

Say what you built, what you left out on purpose, what you chose not to test, any place you deviated from the plan and why, and the gate results. Short.
