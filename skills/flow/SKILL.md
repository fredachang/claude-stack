---
name: flow
description: Run a change end to end. Restate the intent, analyze, scope for my approval, plan a stack, wait for my go, then build and clean each PR. Use for /flow.
disable-model-invocation: true
argument-hint: <what to build or change>
---

# Flow

Chain the skills end to end.

- **Hub.** Keep one hub for the feature per `hub`. Every artifact of the flow goes to it.
- **Plan.** Follow `intent`, then `ground` if an external rule applies, then `analyze` (always, even for a small change), then `scope`, then `spec`.
- **Go.** Stop for my go with the plan link and whether any decisions are open. Do not list them in chat. Write no code before it.
- **Build.** Per PR, bottom first: branch from its base, build with `execute`, pass the gates, commit. Then spawn a fresh `clean` agent with the branch and base. Read its diff, drop behaviour changes, rerun gates, commit separately.
- **Ship.** Push and open each PR with the hub link in the body. If the PR text no longer matches the plan, fix the plan first. Update the hub `Overview` with each PR. If a PR changes UI, run `pr-screenshots` after the PR is open.
- **Autonomy.** After my go, decide reversible choices and log new ones as `my call` in the plan. Pause only for irreversible actions. Stop after two failed gate fixes.
- **Report.** Hand back the hub link, one line per PR, plus decisions, `clean` issues and deviations.
