---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, under one set of key product and technical decisions, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Plan a stack

The plan is the deliverable. Write no production code.

## Steps

1. **Start from the intent.** Use the intent already in this chat, with my corrections. If there is none, follow the `intent` skill.
2. **Understand the change.** Use the analysis already in this chat. Otherwise read the code the change touches, and the neighbours whose patterns it should follow. If the change implements an external rule or specification, use the `ground` findings, or follow the `ground` skill first.
3. **Settle the key decisions.** Settle them before you split the work. Every PR is built under them.
   - **Product.** What the user sees and does, at each point where the product could reasonably go two ways. Write each one in the user's words, with the value. If the change has nothing a user sees, say so.
   - **Technical.** The choices that shape every PR and are costly to change later: data, server, API, client and rollout. Write each one so that a reviewer could disagree with it. Show the data shape when the change touches the schema.
   - Mark the source of each decision: `you said`, `app pattern` with the place, or `my call`.
4. **Split into a stack.** Order bottom first.
   - Each PR is deployable alone. With only it and the PRs below it merged, production still works.
   - A rename, schema change or refactor gets its own PR ahead of the behaviour it enables.
   - Add the new path, switch the callers, then remove the old path.
   - If dead code or an obsolete path is in the way, its removal is the first PR.
   - If the change is one or two files with an obvious approach, make a one-PR plan.
5. **Detail each PR.** For each PR, say why it exists, what is true after merge, the key files, the behaviour, the assumptions and the key tests. Choose the tests by the rules of the `test` skill.
   - Write the PRs yourself.
   - If one PR is complex, spawn a subagent for that PR only. Complex means many files, a hard migration, or behaviour with many edge cases. Give the subagent the key decisions, the scope of each PR in the stack, and the code findings for its files.
6. **Publish.** Call the artifacts `guide` first. Choose the format that shows this plan best. The page holds the context, the intent, the key decisions, the stack, each PR, what is out of scope and the open questions.
7. **Ask, then wait.** In chat, give the link, the PR titles in order and the `my call` decisions. Ask each open question with the question tool, with the recommended option first. Ask a maximum of four at one time. Wait for my go before you build.
8. **Record each answer.** When I answer a question or correct a decision, update the decision and each PR that it changes. Publish a new version. Keep each question and its rejected option on the page.

## Rules

- Succinct beats complete. Cut anything I would not push back on.
- Make each point once. In other places, refer to it.
- The page is for my review, not for the builder. Leave out a detail that only the builder needs.
- A PR never contradicts a key decision. If a PR raises a new choice that I might overrule, add it to the key decisions.
- If a PR cannot deploy alone, split it again. If no split is possible, ask me before the build.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
