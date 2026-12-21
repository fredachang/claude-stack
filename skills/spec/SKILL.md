---
name: spec
description: Plan a change as a stack of small PRs, each deployable on its own, under one set of key product and technical decisions, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Plan a stack

The plan is the deliverable. Write no production code.

- Start from the intent and analysis in chat; otherwise follow `intent` and read the code. Use `ground` for external rules.
- Settle key decisions first: product (what the user sees, in their words) and technical (data, API, rollout; show schema changes). Tag each `you said`, `app pattern` or `my call`. No PR contradicts them.
- Split bottom first into PRs that each deploy alone: refactors and schema first, then add the new path, switch callers, remove the old. Per PR: why, result, key files, behaviour, assumptions, key tests per `test`. Use a subagent only for a complex PR.
- Publish an artifact (`guide` first): context, intent, decisions, stack, PRs, out of scope, open questions. Make each point once, for my review, not the builder's.
- In chat give the link, PR titles and `my call` decisions. Ask open questions with the question tool, max four, recommendation first. Wait for my go. Record answers on the page.
