---
name: spec
description: Plan a change as a stack of small PRs, with key decisions and a high-level design, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
---

# Plan a stack

The plan is the deliverable. Write no production code.

## The page

One artifact per spec, updated at the same link. Call the artifacts `guide` first. In order:

1. **Goal.** From step 2.
2. **Decisions.** **In scope**, **Out of scope** and **Side effects**: options and your recommendation until I answer, then what I chose.
3. **High-level design.** From step 4.
4. **Open questions.** Unanswered ones from step 5. Omit if none.

Decisions and questions go on the page, not in chat. In chat, give only the link.

## Steps

1. **Ground the plan.** Always invoke the `analyze` skill on the area the change touches, and plan from what it finds. Have it cover the neighbours whose patterns the change should follow, and the other features that share the code. Skip it only when this chat already has an analysis of that area.
2. **Restate the goal.** Say what I want and why, as a few short dot points in plain language. Cover my intent, not the implementation.
3. **Clarify the key design decisions.** Product, user experience or technical.
   - A decision is key when a different answer would do any of these. Decide anything smaller yourself.
     - Meaningfully change what users see or do.
     - Force a re-plan: changes across several PRs, not one surgical change in a single PR.
     - Be hard to change once built. The hallmark is having to rebase or restack through several PRs to make the change.
   - Ask only about decisions this change raises. Where best practice or an existing pattern in the repo settles it, follow that and don't ask.
   - **Naming.** When the change introduces a new concept, entity or feature, treat its name as a key decision. Offer two or three names with your recommendation, and say what each would suggest to a user or developer. Follow the words the product and code already use, and flag any clash with an existing name. Don't ask about helpers, files or variables.
   - Group what you raise under three headings:
     - **In scope.** What this change will do, and how.
     - **Out of scope.** Only the key things it won't do: ones I might expect it to, or that would be costly to add later. Don't list everything we're not doing, or restate an in-scope decision from the other side.
     - **Side effects.** Major ones only: features outside what I asked for that would behave noticeably differently. For each, say what it does now, what it would do after, and whether it can be avoided. Leave out minor ones.
   - Give the options and your recommendation for each decision.
   - Publish the page with the goal and decisions. If there is a decision to make or a side effect to flag, wait for my answers. Otherwise carry on.
4. **Sketch the high-level design.** Once any answers are in, add it to the page. Cover each part the change touches:
   - **Data.** For new data or schemas, the data shape and the schemas. These are usually short, so show them in full.
   - **Server.** For repos, services, workflows or routers, outline the key changes. Prefer dot points and tables.
   - **Client.** For UI, mocks that match the app's existing look. One mock for a simple change to existing UX. A few, up to three, for a new feature with several new components.
   - **PR split.** Recommend how many PRs, then one line per PR with its goal stated simply (and easily understood in the context of the overall goal from step 2): what happens inside each PR comes later. Split by these rules:
     - A rename, schema change or refactor gets its own PR ahead of the behavior it enables.
     - Simple, readable code comes before making each PR deployable on its own.
     - Preferred order is lowest layer first: data and schema, then server (repositories, services, routers), then client.
5. **Raise open questions.** Only those that are a key decision, or would change one, as defined in step 3.
   - Gather them from all the earlier steps: anything left unanswered, answered vaguely or deferred, and any new decision that has come up since, including from the high-level design.
   - Give the options and your recommendation for each, in a line or two.
   - Add them to the page without pausing. When I answer, update the decisions and design to match.
6. **Stop.** Give the link and wait for my go before building.

## Rules

- Succinct beats complete. Cut anything I would not push back on.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
