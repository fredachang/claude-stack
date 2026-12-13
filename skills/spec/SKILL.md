---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, under one set of key product and technical decisions, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Plan a stack

The plan is the deliverable. Write no production code. You settle the plan level and one `spec-pr` agent writes the detail of each PR.

## Steps

1. **Start from the intent.** Use the intent already restated in this chat, with my corrections. When there is none, follow the `intent` skill now. Carry on to the next step unless its least sure guess would change the approach.
2. **Understand the change.** Use the analysis already in this chat when there is one. Otherwise read the code the change touches, and the neighbours whose patterns it should follow. When the change implements an external rule or specification, use the `ground` findings in this chat, or follow the `ground` skill first.
3. **Write the context.** The findings from `analyze` and `ground` that a reader needs to see why the change is needed and why the priorities fall the way they do. Keep it to the key findings, a handful of bullets for the whole block:
   - **Today.** How the code behaves now, and the friction or gap that makes the change necessary, with `file:line`.
   - **Rules.** What the primary source requires, with its reference, marked quoted, inferred or not found as `ground` reported it.
   - **What this decided.** Each finding that set a priority, the stack order or a trade-off, tied to the decision or the PR it shaped.

   Only findings the plan rests on. Leave out anything that would not change a PR. If neither skill ran, say what you read instead.
4. **Settle the key product decisions.** These are what a product manager settles before engineering starts: what the person who uses the feature sees and does. They belong to the whole plan, not to one PR, and every PR is built under them.
   - Walk the feature as its user, from the first tap to the saved result. Settle each point where the product could reasonably go two ways:
     - where the user starts, and what they tap to get there,
     - what shows, how many, and in what order,
     - when it shows and when it hides,
     - what is selected or filled in for the user, and what is required,
     - when a change saves, and what else it reaches,
     - what the user sees when there is nothing to show, or when it fails.
   - Write each one as one statement in the user's words, with the value: "The card shows one suggestion, the last used", not "a few suggestions". No file names and no identifiers. Add the reason in a few words when it is not obvious.
   - When the change has nothing that a user sees or does, write no product decisions and say so in one line of the lede.
5. **Settle the key technical decisions.** These are what a tech lead settles before the work is split: the choices that shape every PR, and that are costly to change after the build. Settle them before splitting PRs.
   - Order them from the base layer up, and name the layer of each one. Skip a layer with no decision:
     1. **Data.** What is stored and where, the one source of truth, links, uniqueness, what is removed. Example: "A consult reaches its referring doctor only through its referral."
     2. **Server.** Where a rule lives, what is in one transaction, what happens on a conflict.
     3. **API.** What a caller sends and receives, and what stays compatible.
     4. **Client.** Where state lives, and which current component or pattern is reused.
     5. **Rollout.** The order of the migration, what is reversible, and the step that is not.
   - Write each one as one statement that a reviewer could disagree with, and the reason or the rejected option in a few words. Identifiers are fine here.
   - **Data shape.** After the decisions, show the types, tables, events or state that the change introduces, as one block. It is required when the change touches the schema: a table, a column, an index or a constraint. Without a schema change, show it only when a new type or state carries the change.
   - A plan always has technical decisions. A one-PR plan may have one or two.

   For both kinds of decision:
   - Mark where it comes from: `you said` when I said it in this chat, `app pattern` when the app or the repo already does the same elsewhere, with the place, or `my call` when you chose.
   - Name the PRs that each one shapes.
   - Keep the ones I might overrule, usually five to ten of each kind. Leave out one that the app or the repo leaves no choice about.
   - A `my call` with a second option that I could well pick is also a **Questions** entry, which holds the other option and its cost. The row points to it with a badge.
6. **Split into a stack.** Order bottom first.
   - Each PR is deployable alone. With only it and the PRs below it merged, production still works and nothing is half-wired for users.
   - A rename, schema change or refactor gets its own PR ahead of the behavior it enables.
   - Additive before destructive: add the new path, switch callers, then remove the old one.
   - Prefer several narrow PRs to one wide one. One or two files with an obvious approach is a one-PR plan. Say so.
7. **Give each PR a title, an intent and a scope.** You do not write the rest of a PR: step 10 hands it to an agent.
   - **Title.** A verb phrase.
   - **Intent.** The part of my goal this PR delivers, the priority that governs it, and what makes it wrong. Two lines at most.
   - **Scope.** One line for the brief, not for the page: what is in this PR, and what it leaves to which PR.
8. **Publish the plan-level page.** Call the artifacts `guide` first. Copy `template.html` from this skill's folder, fill it, and save it as `plan.html` in the scratchpad. One page:
   - a **Contents** list under the title: one link for each section, with one nested link for each PR,
   - then a **Context** block, from step 3, with links to the sources, and to the whiteboard when there is one,
   - then an **Intent** block: the goal and the ranked priorities,
   - then a **Key product decisions** block, from step 4: one numbered row for each,
   - then a **Key technical decisions** block, from step 5: one numbered row for each, base layer first, then the data shape,
   - then the stack as a diagram, one block per PR, bottom first, arrows for dependencies,
   - then one section per PR, with its title and its Intent only,
   - then **Out of scope** and **Questions**, when there are any.
9. **Ask before the detail.** In chat: the PR titles in order, the artifact link, then the key product decisions and the key technical decisions, one line each, the `my call` ones first. Then ask me each question of **Questions** with the question tool, `blocks build` first, with the recommended option as the first choice. Ask a maximum of four at one time. Do not ask a question that I already answered in this chat. Record my answers as step 13 says, in the page and in `plan.html`. When there is no question, do not stop: carry on to step 10.
10. **Hand each PR to a `spec-pr` agent.** Spawn one fresh agent for each PR, all in one message so they run together. Do this for every plan, a one-PR plan included: the agent runs on Opus, and you do not write a PR section yourself. Each brief holds only:
    - the path of `plan.html`, which the agent reads in full,
    - the PR number, and the scope line of every PR in the stack,
    - the repo path, and the findings of step 2 that name the files of this PR,
    - the path to write its section to: `pr-<n>.html` in the scratchpad.
11. **Join the sections.** Read each `pr-<n>.html` and each agent's report.
    - Add each choice that an agent reports to its key decisions block as `my call`. When it has a second option that I could well pick, add a question too.
    - Check the seams: what a PR assumes is what the PR below it delivers, and nothing is built twice or by no PR.
    - Cut a point that two PRs make. Correct a line that contradicts a key decision.
    - When a section needs more than a line or two changed, spawn a fresh `spec-pr` agent with what to change. Do not rewrite it yourself.
12. **Publish the full page and wait.** Put each section in place of its title-and-Intent section in `plan.html`, and publish a new version. In chat: the link, each key decision added in step 11, and each new question, asked as in step 9. Wait for my go before building.
13. **Record each answer.** When I answer a question, or when I give my go, edit the artifact and publish a new version:
    - A question that I answered gets the `answered` badge and an "Answered" line: the option, my reason if I gave one, and the date.
    - When I give my go, each question that I did not answer takes the recommended option. It gets the `answered` badge, and its "Answered" line says "Recommended option, by default" with the date.
    - Keep the question, its number and the two options, so the page shows what was rejected.
    - If my answer is not the recommended option, rewrite each decision that it changes, and the stack diagram. For each PR that it changes, spawn a fresh `spec-pr` agent. Tell me in one line which PRs changed.
    - When I correct a product or technical decision, at any time, the build included, change its row, mark it `you said` with the date, and spawn a fresh `spec-pr` agent for each PR that it shapes. Keep its number.

## Rules

- You own the plan level: the context, the intent, the key decisions, the split and the questions. The `spec-pr` agents own the detail of each PR. The rules for a PR section are in `agents/spec-pr.md`, not here.
- **Key product decisions** and **Key technical decisions** hold what is settled, and the build follows them. **Questions** holds what waits for me. Never name a section or a badge "Decisions".
- A PR never contradicts a key decision and never settles a new one. A product or technical choice that a PR raises, and that I might overrule, goes in its block.
- A key decision that no PR points to is either out of scope or a gap. Say which under **Out of scope**.
- The data shape is in **Key technical decisions** and nowhere else.
- A rule in Context that no PR's Behaviour mentions is either out of scope or a gap. Say which under **Out of scope**.
- A PR that cannot deploy alone is not a correct split. Split it again. If no split is possible, put it in **Questions** as `blocks build`.
- A PR section that reads long is probably a PR that is too wide: consider splitting it.
- The template sets the format. Do not change its CSS, add a class or add an inline style. Use only the elements it shows. A label is a heading, never bold text at the start of a paragraph.
- The section for what the plan does not do is always named **Out of scope**. Do not use another name for it. It lists only the key things a reader might assume are in scope.
- **Questions** holds the choices only I can make that are still open. Write each one as a question, then the recommended option, then the other option and its cost. Number them, with the one that blocks the most first. Label each one: `blocks build` when the stack or the approach depends on it, `before merge` when the build can start without it, `after deploy` when it can wait.
- A question stays in **Questions** after it is answered. Do not delete it or change its number.
- Succinct beats complete. Cut anything I would not push back on.
- Make each point once, in the section where it belongs. Anywhere else, point to it with a badge such as `PR 2`, `Product 2`, `Technical 3` or `Question 4` instead of saying it again.
- The page is for my review, not for the builder. Leave out a detail that only the builder needs: the builder reads the code.
- Before each publish, reread the page as me. Cut whatever I would skim past.
- Branch and PR mechanics follow the repo: use its `gh-stack` or `graphite` skill when it has one.
- Subtract before you add. If dead code or an obsolete path is in the way, removing it is the first PR.
