---
name: spec
description: Plan a change as a stack of small PRs, each simple to review, under one set of key data and technical decisions, published as an artifact. Use for /spec or "plan this as a stack".
argument-hint: <what to build or change>
model: fable
---

# Spec

Plan a stack of PRs. The plan is the deliverable. Write no production code.

- **Start.** Start from the intent and analysis in chat; otherwise follow `intent` and read the code. Use `ground` for external rules. If an approved `scope` is in chat, start from it. Do not repeat its decisions, PRD, out of scope or anything else in it.
- **Decisions.** Settle key decisions first: data (schemas, data models, relations) and technical (services, API, rollout). If one changes a product decision in the scope, stop and update the scope first.
- **Split.** Split into PRs. Choose the simplest split that is easiest to review. Work in order from the lowest layer: data, schema, repositories, services, routers, then client. Put the backend and the frontend in different PRs, unless one PR is easier to review. If a PR must not deploy alone, say so and name the PR it waits for. Use a subagent only for a complex PR.
- **Publish.** Publish an artifact (`guide` first): context, intent, a link to the scope if there is one. Add it to the feature hub per `hub`.
