---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, with core changes, rationale and pseudocode, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Plan a stack

The plan is the deliverable. Write no production code.

## Steps

1. **Start from the intent.** Use the intent already restated in this chat, with my corrections. When there is none, follow the `intent` skill now. Carry on to the next step unless its least sure guess would change the approach.
2. **Understand the change.** Use the analysis already in this chat when there is one. Otherwise read the code the change touches, and the neighbours whose patterns it should follow. When the change implements an external rule or specification, use the `ground` findings in this chat, or follow the `ground` skill first.
3. **Write the context.** The findings from `analyze` and `ground` that a reader needs to see why the change is needed and why the priorities fall the way they do. Three to six bullets:
   - **Today.** How the code behaves now, and the friction or gap that makes the change necessary, with `file:line`.
   - **Rules.** What the primary source requires, with its reference, marked quoted, inferred or not found as `ground` reported it.
   - **What this decided.** Each finding that set a priority, the stack order or a trade-off, tied to the PR it shaped.

   Only findings the plan rests on. Leave out anything that would not change a PR. If neither skill ran, say what you read instead.
4. **Name the data shape first.** Decide the types, tables, events or state the change introduces before splitting PRs.
5. **Split into a stack.** Order bottom first.
   - Each PR is deployable alone. With only it and the PRs below it merged, production still works and nothing is half-wired for users.
   - A rename, schema change or refactor gets its own PR ahead of the behavior it enables.
   - Additive before destructive: add the new path, switch callers, then remove the old one.
   - Prefer several narrow PRs to one wide one. One or two files with an obvious approach is a one-PR plan. Say so.
6. **Write each PR.** Keep it short enough to read in a minute.
   - **Title.** A verb phrase.
   - **Intent.** The part of my goal this PR delivers, the priority that governs it, and what it deliberately does not care about. Two lines at most.
   - **Core changes.** Two to five bullets. Files or areas, not every line.
   - **Why.** Why this approach, and why it sits at this point in the stack. Point to the context finding or the `ground` reference that drives it.
   - **Behaviour.** What the system does after this PR, as a numbered decision rule in plain words, then a table of worked examples: input and result. Cover the common case, each branch and each edge, such as empty, missing and mixed. No code. Say what is not special-cased when a reader might assume it is. When a step exists because of a rule in Context, name the rule beside it. For a PR that changes no behaviour, write "Unchanged".
   - **Rests on a guess.** Only when a step of Behaviour depends on an inferred or not-found finding: which step, what the guess is, and what a user would see if it is wrong.
   - **Sketch.** Only when the shape is not obvious from Behaviour. Signatures, types and pseudocode for the load-bearing part. Follow the repo's conventions.
   - **Tests.** Always present. Group the tests by type, in the words the repo uses, such as unit, integration and e2e. For each type give the count, then one line for each test: the behavior it proves. Mark each test as new or changed. When a PR has no tests, write "None", the reason, and the check that proves the PR instead.
   - **Safe to deploy alone because.** One line.
   - **Done when.** The observable result, and the check that proves it.
7. **Publish it as an artifact.** Call the artifacts `guide` first. One page:
   - a **Context** block at the very top, from step 3, with links to the sources, and to the whiteboard when there is one,
   - then an **Intent** block: the goal and the ranked priorities,
   - then the stack as a diagram, one block per PR, bottom first, arrows for dependencies,
   - then a **Tests** table: one row per PR, one column per test type, the count in each cell, and a total row,
   - then one section per PR with the fields above,
   - then **Left out** and **Calls for me**, when there are any.
8. **Reply and stop.** In chat: the PR titles in order, the artifact link, and only the decisions I have to make. Wait for my go before building.

## Rules

- The Tests field is an outline, not a quota. Do not add a test to fill a type. List only tests that prove behavior a caller can observe.
- A rule in Context that no PR's Behaviour mentions is either out of scope or a gap. Say which under **Left out**.
- Before publishing, write the three questions a reviewer is most likely to ask about each PR. If the plan does not already answer one, fix the plan. Do not publish the list.
- Succinct beats complete. Cut anything I would not push back on.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
