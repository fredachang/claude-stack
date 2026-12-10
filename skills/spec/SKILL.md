---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, with core changes, behaviour and pseudocode, published as an artifact. Use for /spec or "plan this as a stack".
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
6. **Write each PR.** Each PR has a title, a verb phrase, and these six fields. Use these names, in this order, in every PR of every plan. Do not add, rename, remove or reorder a field. When a field has no content, write "None" and the reason in one line. Keep the PR short enough to read in a minute.
   1. **Intent.** The part of my goal this PR delivers, the priority that governs it, and what makes it wrong. Two lines at most.
   2. **Core changes.** One bullet for each file the PR changes, test files excluded: the path, `(new)` or `(deleted)` when it applies, and the change in one line. List each file. Do not write an area in place of a file.
   3. **Behaviour.** What the system does after this PR, as a numbered decision rule in plain words, then a table of worked examples: input and result. Cover the common case, each branch and each edge, such as empty, missing and mixed. No code. Say what is not special-cased when a reader might assume it is. When a step exists because of a rule in Context, name the rule beside it. For a PR that changes no behaviour, write "Unchanged".
   4. **Assumptions.** Each step of Behaviour that depends on an inferred or not-found finding: which step, the assumption, and what a user sees if it is wrong.
   5. **Sketch.** Always present for a PR that changes behaviour. Show the code a reviewer reads first: the new or changed types and constants, the signature and a pseudocode body for each load-bearing function, and the call site that changes. Put the file name in a comment above each part. Follow the repo's conventions. Ten to thirty lines. For a PR that changes no behaviour, show the signatures that move or change.
   6. **Tests.** One group for each test file, with the file path as the label and `(new)` when the PR creates the file. In each group, one row for each test: the behaviour it proves, and new or changed. Put a check that runs after deploy in a last group named "After deploy". Write no text after the last group. When a PR has no tests, write "None" and the reason.
7. **Publish it as an artifact.** Call the artifacts `guide` first. Copy `template.html` from this skill's folder and fill it. One page:
   - a **Contents** list under the title: one link for each section, with one nested link for each PR,
   - then a **Context** block, from step 3, with links to the sources, and to the whiteboard when there is one,
   - then an **Intent** block: the goal and the ranked priorities,
   - then the stack as a diagram, one block per PR, bottom first, arrows for dependencies,
   - then one section per PR with the six fields of step 6,
   - then **Out of scope** and **Decisions**, when there are any.
8. **Reply and stop.** In chat: the PR titles in order, the artifact link, and only the decisions I have to make. Wait for my go before building.

## Rules

- Test through the highest function a caller uses, such as the built request, not each helper below it. Test a helper directly only when the caller cannot reach one of its branches.
- One test for each different result, not for each example. Examples with the same result are rows of one table-driven test. The Behaviour table already lists the examples, so do not repeat them as tests.
- Do not test what the type checker, lint or the schema already enforces.
- Do not add a test to fill a type. If a PR needs more than three or four tests, say why in one line.
- Never show a test count without the list of tests it counts. Tests belong to their PR: do not write a tests summary or a totals table for the stack.
- A rule in Context that no PR's Behaviour mentions is either out of scope or a gap. Say which under **Out of scope**.
- Before publishing, compare each PR with the six field names in step 6. Correct each difference.
- Each PR section reads alone. A rule name such as "Rule A" appears only as a badge after a sentence, never as the subject of a sentence.
- A PR that cannot deploy alone is not a correct split. Split it again. If no split is possible, put it in **Decisions** as `blocks build`.
- Before publishing, write the three questions a reviewer is most likely to ask about each PR. If the plan does not already answer one, fix the plan. Do not publish the list.
- The template sets the format. Do not change its CSS, add a class or add an inline style. Use only the elements it shows. A label is a heading, never bold text at the start of a paragraph.
- The section for what the plan does not do is always named **Out of scope**. Do not use another name for it.
- **Decisions** holds the choices only I can make. Write each one as a question, then the recommended option, then the other option and its cost. Number them, with the one that blocks the most first. Label each one: `blocks build` when the stack or the approach depends on it, `before merge` when the build can start without it, `after deploy` when it can wait.
- Succinct beats complete. Cut anything I would not push back on.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
