---
name: execute
description: My engineering principles and code preferences. Load before writing, changing or reviewing code in any repo, and for /execute.
argument-hint: [what to build]
---

# Execute

How I want code written. Repo rules (`CLAUDE.md`, `AGENTS.md`, lint) win.

- **Readability.** Make readability and simplicity the first priority.
- **Comments.** Do not add comments. Make the code its own documentation.
- **Separation of concerns.** Give each unit one concern.
- **Naming.** Follow the naming patterns that exist. Do not invent a domain concept that does not exist yet, unless it is absolutely necessary.
- **Components.** Use the repo's UI package, component library and icon library. Wrap a component to make a variant, never fork it. Ask before you add a library.
- **Tests.** Add only happy path e2e tests, and unit tests for critical parent functions, not for each function.
- **Ship first.** When the code is complete and the tests pass, commit, push and open the PR. Do this before any screenshot work. Skip this rule for a review, or if your brief or another skill sets a different order or says not to commit.
- **Planned PRs.** If you build a PR from a plan, finish with the **Done** step of the `hub` skill.
