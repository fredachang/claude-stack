---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, with core changes, rationale and pseudocode, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
---

# Plan a stack

The plan is the deliverable. Write no production code.

## Steps

1. **Understand the change.** Use the analysis already in this chat when there is one. Otherwise read the code the change touches, and the neighbours whose patterns it should follow.
2. **Name the data shape first.** Decide the types, tables, events or state the change introduces before splitting PRs.
3. **Split into a stack.** Order bottom first.
   - Each PR is deployable alone. With only it and the PRs below it merged, production still works and nothing is half-wired for users.
   - A rename, schema change or refactor gets its own PR ahead of the behavior it enables.
   - Additive before destructive: add the new path, switch callers, then remove the old one.
   - Prefer several narrow PRs to one wide one. One or two files with an obvious approach is a one-PR plan. Say so.
4. **Write each PR.** Keep it short enough to read in a minute.
   - **Title.** A verb phrase.
   - **Core changes.** Two to five bullets. Files or areas, not every line.
   - **Why.** The rationale, and why it sits at this point in the stack.
   - **Sketch.** Signatures, types and pseudocode for the load-bearing part only. Follow the repo's conventions.
   - **Safe to deploy alone because.** One line.
   - **Done when.** The observable result, and the check that proves it.
5. **Publish it as an artifact.** Call the artifacts `guide` first. One page:
   - the stack as a diagram at the top, one block per PR, bottom first, arrows for dependencies,
   - then one section per PR with the fields above,
   - then **Left out** and **Calls for me**, when there are any.
6. **Reply and stop.** In chat: the PR titles in order, the artifact link, and only the decisions I have to make. Wait for my go before building.

## Rules

- Succinct beats complete. Cut anything I would not push back on.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
