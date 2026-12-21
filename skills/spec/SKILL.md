---
name: spec
description: Plan a change as a stack of small PRs, each simple to review, under one set of key data and technical decisions, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Plan a stack

The plan is the deliverable. Write no production code.

- Start from the intent and analysis in chat; otherwise follow `intent` and read the code. Use `ground` for external rules.
- Settle key decisions first: data (schemas, data models, relations) and technical (services, API, rollout).
- Split bottom first into small PRs. Choose the simplest split that is easiest to review: refactors and schema first, then add the new path, switch callers, remove the old. If a PR must not deploy alone, say so and name the PR it waits for. Per PR: why, result, key files, behaviour, assumptions, key tests per `test`. Use a subagent only for a complex PR.
- Publish an artifact (`guide` first): context, intent, decisions, stack, PRs, open questions. Make each point once, for my review, not the builder's.
- In chat give the link, PR titles and `my call` decisions. Ask open questions with the question tool, max four, recommendation first. Wait for my go. Record answers on the page.
