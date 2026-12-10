---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, with core changes, rationale and pseudocode, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
---

# Plan a stack

The plan is the deliverable. Write no production code.

## Steps

1. **Restate the intent.** Follow the `intent` skill. Carry on to the next step unless its least-sure guess would change the approach.
2. **Understand the change.** Use the analysis already in this chat when there is one. Otherwise read the code the change touches, and the neighbours whose patterns it should follow. When the change implements an external rule or specification, use the `ground` findings in this chat, or follow the `ground` skill first.
3. **Name the data shape first.** Decide the types, tables, events or state the change introduces before splitting PRs.
4. **Split into a stack.** Order bottom first.
   - Each PR is deployable alone. With only it and the PRs below it merged, production still works and nothing is half-wired for users.
   - A rename, schema change or refactor gets its own PR ahead of the behavior it enables.
   - Additive before destructive: add the new path, switch callers, then remove the old one.
   - Prefer several narrow PRs to one wide one. One or two files with an obvious approach is a one-PR plan. Say so.
5. **Write each PR.** Keep it short enough to read in a minute.
   - **Title.** A verb phrase.
   - **Intent.** The part of my goal this PR delivers, the priority that governs it, and what it deliberately does not care about. Two lines at most.
   - **Core changes.** Two to five bullets. Files or areas, not every line.
   - **Why.** Why this approach, and why it sits at this point in the stack. When an external rule drives the PR, cite the reference `ground` found.
   - **Sketch.** Signatures, types and pseudocode for the load-bearing part only. Follow the repo's conventions.
   - **Safe to deploy alone because.** One line.
   - **Done when.** The observable result, and the check that proves it.
6. **Publish it as an artifact.** Call the artifacts `guide` first. One page:
   - an **Intent** block at the very top: the goal and the ranked priorities,
   - then the stack as a diagram, one block per PR, bottom first, arrows for dependencies,
   - then one section per PR with the fields above,
   - then **Left out** and **Calls for me**, when there are any.
7. **Reply and stop.** In chat: the PR titles in order, the artifact link, and only the decisions I have to make. Wait for my go before building.

## Rules

- Succinct beats complete. Cut anything I would not push back on.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
