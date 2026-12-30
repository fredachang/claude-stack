---
name: flow
description: Run a change end to end. Analyze, plan a stack, wait for my go, then build each PR. Use for /flow.
disable-model-invocation: true
argument-hint: <what to build or change>
---

# Flow

Chain the skills end to end.

- **Hub.** Keep one hub for the feature per `hub`. Every artifact of the flow goes to it.
- **Plan.** Follow `ground` if an external rule applies, then `analyze` (always, even for a small change), then `spec`.
- **Go.** Stop for my go with the plan link and whether any decisions are open. Do not list them in chat. Write no code before it.
- **Build.** Per PR, bottom first: branch from its base, run the **Deep plan** step of `spec` if the PR is `deep`, build with `execute`, pass the gates, commit.
- **Ship.** Push and open each PR with the hub link in the body. If the PR text no longer matches the plan, fix the plan first. Then run the **Done** step of `hub` for each PR. If a PR changes UI, run `pr-screenshots` after the PR is open.
- **Autonomy.** After my go, decide reversible choices and log new ones as `my call` in the plan. Pause only for irreversible actions or a deep plan that breaks a key decision or another PR. Stop after two failed gate fixes.
- **Report.** Hand back the hub link, one line per PR, plus decisions and deviations.
