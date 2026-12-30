---
name: hub
description: Keep one hub artifact for each feature, with a tab for each skill and its artifacts embedded live. Use after a skill publishes an artifact for a feature, after you build a PR from a plan, and for /hub.
argument-hint: [feature]
---

# Hub

One hub page collects the artifacts of one feature. A feature can have many branches and PRs.

- **Find.** Name the feature in two to four words from its goal. Title the hub `Hub: <feature>`. Find it with `list_artifacts` and the query `Hub:`. If none matches, create it. If more than one can match, ask me.
- **Tabs.** Keep one tab for each skill, not for each artifact. Use this order, and add a tab only when it has content. Do not add an overview or a summary, because the embeds hold that content. If a hub has other tabs, move their embeds and PR statuses into these, then remove those tabs.
  - `Analyze & ground`: the `analyze` and `ground` pages.
  - `Spec`: the `spec` page, with its design and mocks.
  - `PR plans`: one section for each PR, in PR order: its status, its link, its `pr-planner` plan if it is `deep`, and its key deviations.
  - `Screenshots`: the `pr-screenshots` pages, in PR order.
- **Embed.** Embed each artifact live under its own heading (artifacts `guide` embedding topic first). Never copy its content. If the artifact is there already, replace its embed. The child artifact keeps its own versions.
- **Done.** After you build a PR from a plan, set its status to `done` in `PR plans`. Compare the diff with the plan you built from: the deep plan if there is one, otherwise the spec. If you used the spec, name it as the plan. Highlight each key deviation: what the plan said, what you did, and why. A deviation is key if it changes behavior, design, scope or a later PR. If it changes a later PR, name that PR. If there is none, write `No key deviations`.
- **Report.** Give me the hub link. Tell me to share each child artifact with each person who gets the hub.
