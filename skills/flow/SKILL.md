---
name: flow
description: Run a change end to end. Restate the intent, analyze, scope for my approval, plan a stack, wait for my go, then build and clean each PR. Use for /flow.
disable-model-invocation: true
argument-hint: <what to build or change>
---

# Flow

Chain the skills end to end.

- **Plan.** Follow `intent`, then find or create the feature hub per `hub`, then `ground` if an external rule applies, then `analyze` with findings in chat and no whiteboard (skip for one or two obvious files), then `scope`. Wait for my approval of the scope, then follow `spec`.
- **Go.** Stop for my go with the plan link, key decisions and my questions. Write no code before it.
- **Build.** Per PR, bottom first: branch from its base, build with `execute`, pass the gates, commit. Then spawn a fresh `clean` agent, read its diff yourself, drop behaviour changes, rerun gates, commit separately.
- **Ship.** Push and open each PR with `## Description` and `## Intent` copied from the plan, and the hub link; fix the plan first if they changed. Update the hub `Overview`. UI PRs follow `pr-screenshots`.
- **Autonomy.** After my go, decide reversible choices and log new ones as `my call` in the plan. Pause only for irreversible actions. Stop after two failed gate fixes.
- **Report.** Hand back the hub link, one line per PR, plus decisions, `clean` issues and deviations.
