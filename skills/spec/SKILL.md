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
- **Split.** Split into PRs. Choose the simplest split that is easiest to review. Work in order from the lowest layer: data, schema, repositories, services, routers, then client. Put the backend and the frontend in different PRs, unless one PR is easier to review. If a PR must not deploy alone, say so and name the PR it waits for.
- **Server changes.** In each PR plan, show services, repositories and server utils as tables, one table for each kind that the PR touches. Use three columns: name, status, and what it does in this PR. The status is `new`, `changed`, `removed` or `used` (called, not changed). Write one to three short sentences in the last column. Do not break a name across lines.
- **Subagents.** If the stack has more than 3 PRs and a PR changes more than 5 files, plan that PR in a fresh subagent. Each subagent publishes its plan to its own hub tab, `Plan: PR <n>`, so they run in parallel.
- **Publish.** Publish an artifact (`guide` first): context, intent, a link to the scope if there is one. Add it to the feature hub per `hub`.
