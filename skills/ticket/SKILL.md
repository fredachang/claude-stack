---
name: ticket
description: Find or create the Linear ticket for a piece of work, name the branch after it and link it from the hub and the PR. Use before you analyze, plan or change code, and for /ticket.
argument-hint: [ticket ID or scope]
---

# Ticket

Each piece of work has one Linear ticket. One ticket can cover a full stack. If no Linear team covers the repo, skip this skill and tell me.

- **Find.** Always look first. Use the ID that I give or the ID in the branch name. Otherwise, search Linear issues with two or three short queries from the scope. Read the likely matches. Use an open ticket with the same scope and tell me which. If more than one fits, or the only match is closed, ask me.
- **Create.** If none matches, say so and continue to analyze and plan. Create the ticket only when work is about to start: after my go on a plan, before the first branch or code change. Create one for the stack, not one for each PR. Give it a short title, the goal and the hub link if there is one. Never create one for a question, analysis, plan or review.
- **Branch.** Use the ticket's `gitBranchName` exactly. For a stack, add `-pr-<n>` to it for each PR. If the current branch has another name, rename it before the first push. If it is already pushed, ask me.
- **Link.** Show `<ID>: <title>` as a link, without its status, next to the smallest item it covers:
  - The full feature or stack: one line above the tabs in the hub.
  - One PR: its row in the PR list of `spec.html`.
  - A question or finding: next to it, on its page.
  - Postponed work: its item in **Out of scope**.
- **PR body.** Write `Fixes <ID>` in the PR that completes the ticket. Write `Part of <ID>` in the others.
