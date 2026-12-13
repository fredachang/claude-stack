---
name: flow
description: Run a change end to end. Restate the intent, analyze, plan a stack, wait for my go, then build and clean each PR. Use for /flow.
disable-model-invocation: true
argument-hint: <what to build or change>
---

# Flow

Chain the steps. Each one is also usable on its own.

1. **Restate the intent.** Follow the `intent` skill before you read any code. Wait for my answer only when its least sure guess would change the approach. The steps below work from this intent.
2. **Ground.** When the request depends on an external rule or specification, follow the `ground` skill. Otherwise skip it.
3. **Analyze.** Follow the `analyze` skill, steps 1 to 3 only, on the area the request touches. Do not publish a whiteboard. Write the findings in the chat for `spec` to use. Skip this step when the change is one or two files with an obvious approach, and say so.
4. **Plan.** Follow the `spec` skill.
5. **Stop for my go.** Show the plan link, the key product and technical decisions, and the questions that are mine. My go covers building, pushing the branches and opening the PRs. Until then, write no code.
6. **Build each PR, bottom first.** For each PR in the plan:
   1. Create its branch from its base. Use the repo's `gh-stack` or `graphite` skill when it has one.
   2. Build it following the `execute` skill. Only that PR's section of the plan, under the plan's key product and technical decisions.
   3. Run the repo's typecheck, lint and tests, then commit the build.
   4. Spawn a fresh `clean` agent with the branch and base. It leaves its edits uncommitted, so `git diff` shows only what it changed. Read that diff yourself. Do not trust its summary. Drop any edit that changes behavior.
   5. Run the gates again, then commit the cleanup as its own commit. The working tree is clean before the next PR starts.
7. **Open the PRs.** Push and open each PR against its base, ready for review, with titles and bodies per the repo's conventions. Each body opens with `## Description`, then `## Intent`, both copied word for word from that PR's fields in the plan. The three parts of the Description become `### Why`, `### What` and `### Key changes`. If the build changed either one, correct it in the plan artifact first, then copy it, so the plan and the PR always say the same thing. For a PR that changes UI, follow the `pr-screenshots` skill.
8. **Hand back.** One line per PR: link, the intent it delivers, gate results. Then each key decision added or changed during the build, the problems `clean` reported for a human, anything left out, and anything that deviated from the plan.

## Rules

- After my go, do not ask about reversible choices. Decide, note the call in the hand-back, and carry on.
- A choice that the plan did not settle, and that I might overrule, is a key decision: product when it is about what the user sees or does, technical otherwise. Decide, add it to its block in the plan artifact as `my call`, and carry on.
- Pause only for the irreversible: force-pushing a shared branch, a deploy, deleting data.
- If a PR cannot pass its gates after two fix attempts, stop there and report. Do not build on top of it.
- The plan can be wrong. When the code proves it wrong, deviate, and say where and why.
