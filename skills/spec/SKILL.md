---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, with core changes, rationale and pseudocode, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
---

# Plan a stack

The plan is the deliverable. Write no production code.

## Steps

1. **Ground the plan.** Always invoke the `analyze` skill on the area the change touches, and plan from what it finds. Have it cover the neighbours whose patterns the change should follow, and the other features that share the code. Skip it only when this chat already has an analysis of that area.
2. **Restate the goal.** Say what I want and why, as a few short dot points in plain language. Cover my intent, not the implementation.
3. **Clarify the key design decisions.** Product, user experience or technical.
   - A decision is key when a different answer would do any of these. Decide anything smaller yourself.
     - Meaningfully change what users see or do.
     - Force a re-plan: changes across several PRs, not one surgical change in a single PR.
     - Be hard to change once built. The hallmark is having to rebase or restack through several PRs to make the change.
   - Ask only about decisions this change raises. Where best practice or an existing pattern in the repo settles it, follow that and don't ask.
   - Give the options and your recommendation for each.
   - Flag major side effects: features outside what I asked for that would behave noticeably differently. For each, say what it does now, what it would do after, and whether it can be avoided. Leave out minor ones.
   - Publish an artifact with the goal dot points at the top and the decisions under them. Call the artifacts `guide` first.
   - In chat, give only the link and say the decisions are waiting there. Wait for my answers before planning. If there is nothing to ask and no side effect to flag, carry on.
4. **Sketch the high-level design.** Only once the key decisions are confirmed. Cover each part the change touches:
   - **Data.** For new data or schemas, the data shape and the schemas. These are usually short, so show them in full.
   - **Server.** For repos, services, workflows or routers, outline the key changes. Prefer dot points and tables.
   - **Client.** For UI, mocks that match the app's existing look. One mock for a simple change to existing UX. A few, up to three, for a new feature with several new components.
   - **PR split.** Recommend how many PRs, then one line per PR with its goal, bottom first. Short and sharp: what happens inside each PR comes later. For example: `PR1: migration and schema update`, `PR2: server update`, `PR3: UI update`. Split by these rules:
     - Each PR is deployable alone. With only it and the PRs below it merged, production still works and nothing is half-wired for users.
     - A rename, schema change or refactor gets its own PR ahead of the behavior it enables.
     - Additive before destructive: add the new path, switch callers, then remove the old one.
     - Prefer several narrow PRs to one wide one. One or two files with an obvious approach is a one-PR plan. Say so.
   - Add it to the artifact, under the decisions. Create the artifact now if step 3 didn't.
   - In chat, give only the link and say the design and PR split are waiting there. Wait for my confirmation, even when step 3 had nothing to ask. Do not detail the PRs until I confirm both. If I ask for changes, update the page and wait again.
5. **Write each PR.** Follow the confirmed split. Keep it short enough to read in a minute.
   - **Title.** A verb phrase.
   - **Core changes.** Two to five bullets. Files or areas, not every line.
   - **Why.** The rationale, and why it sits at this point in the stack.
   - **Sketch.** Signatures, types and pseudocode for the load-bearing part only. Follow the repo's conventions.
   - **Safe to deploy alone because.** One line.
   - **Done when.** The observable result, and the check that proves it.
6. **Add the stack to the same artifact.** One page, in this order:
   - **Goal.** The dot points from step 2, corrected if I corrected them.
   - **Decisions.** What I chose in step 3, and any new decisions or major side effects that came up while planning, marked as open.
   - **High-level design.** As I confirmed it in step 4. If planning changes it, mark the change as open.
   - **Stack.** Replaces the PR split list. A diagram, one block per PR, bottom first, arrows for dependencies.
   - One section per PR with the fields above.
   - **Left out**, when there is any.
7. **Reply and stop.** In chat: the PR titles in order, the artifact link, and whether any decisions are still open there. Wait for my go before building.

## Rules

- One artifact per spec. Every later edit updates that page at the same link, never a new one. Decisions go there, not in chat.
- Succinct beats complete. Cut anything I would not push back on.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
