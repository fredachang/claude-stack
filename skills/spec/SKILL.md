---
name: spec
description: Plan a change as a stack of small PRs, with key decisions and a high-level design, as an editable doc in the feature hub. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Spec

The plan is the deliverable. Write no production code.

**Doc.** Write the spec as a Claude Doc that I can edit and comment on (docs `guide` first), and show it in the feature hub per `hub`. Title it `Spec: <feature>`. Sections: goal, decisions, design, open questions (omit if none). Decisions go there, not in chat.

- **Ticket.** Run the **Find** step of `ticket`, unless `flow` did.
- **Ground.** Run `analyze` on the area, its patterns and code that shares it, unless chat has it. Use `ground` for external rules.
- **Goal.** What I want and why, in short bullets.
- **Decisions.** Key if it changes what users see, forces a re-plan across PRs or is hard to change later; settle others from repo patterns. New concept names are key: offer 2–3. Group as **In scope**, **Out of scope** (only if expected or costly to add) and **Side effects** (major changes to features I did not ask about: now, after, avoidable?), with options and a recommendation. If any need me, give the link and wait.
- **Design.** Data shapes and schemas in full. Services, repositories, workflows, routers, server utils: a table for each kind with name, status (`new`, `changed`, `removed`, `used`), role. UI: up to three mocks that match the app.
- **Split.** If my open PRs own the code, put each change in its PR and add no new PR. Otherwise, recommend the simplest to review: removals, renames, refactors and schema changes first; lowest layer up; backend apart from frontend. List the PRs in a table with goal and status (`planned` or `done`); name any that cannot deploy alone.
- **PR sections.** One bullet per layer of this repo, lowest first, to show separation of concerns. Name the entity and key change in a few words: `Schema: update <schema> on <table.column>`, `Jobs: update <agent> prompt in <workflow>`. Split data into migrations and type/schema changes. Nest key technical changes. Do not repeat the goal. Give why only if the goal does not make it obvious. End with tests: E2E for key happy paths, as user journeys, not test mechanics; unit for key functions, with why only if the name does not make it obvious. Skip commits and file edits.
- **Depth.** Mark each PR `light` (this plan is enough) or `deep` (unclear code, many callers, risky data), with a reason. I can change it.
- **Deep plan.** Just before you build a `deep` PR, give one `pr-planner` its goal, decisions, design, limits and base. Check the result against this plan. Publish it as `pr-<n>-plan.html` in the hub, not here. If it breaks a key decision or another PR, ask me.
- **Open questions.** Remaining key decisions, including vague or deferred answers and new ones from the design, with options and a recommendation. Do not pause.
- **Stop.** Give the doc link and wait for my go. After it, if there is no ticket, run the **Create** step of `ticket`.
- **Comments.** When I say that I reviewed, read the doc again and list its open comments. Keep my edits. For each comment of mine, make the change or answer, then reply in its thread. Do not resolve it. Ask me before you act on a comment from another person.
