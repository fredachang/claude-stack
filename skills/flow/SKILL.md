---
name: flow
description: Run a change end to end. Analyze, plan a stack, wait for my go, then build each PR. Use for /flow.
disable-model-invocation: true
argument-hint: <what to build or change>
---

# Flow

Chain the skills end to end.

- **Hub.** Keep one hub for the feature per `hub`. Every page of the flow goes in it.
- **Ticket.** Run the **Find** step of `ticket` first.
- **Plan.** Follow `ground` if an external rule applies, then `analyze` (always, even for a small change), then `spec`.
- **Go.** Stop for my go with the plan link and whether any decisions are open. Do not list them in chat. Write no code before it.
- **Build.** If there is no ticket, run the **Create** step of `ticket`. Per PR, bottom first: branch from its base with the name from `ticket`, run the **Deep plan** step of `spec` if the PR is `deep`, build with `execute`, commit.
- **Ship.** Push and open each PR with the hub link and the ticket line in the body. After the PR is open, fix the plan if the PR text no longer matches it. Then run the **Done** step of `hub`. If the PR changes UI, run `pr-screenshots`.
- **Autonomy.** After my go, decide reversible choices and log new ones as `my call` in the plan. Pause only for irreversible actions or a deep plan that breaks a key decision or another PR.
- **Report.** Hand back the hub link, one line per PR, plus decisions and deviations.
