---
name: hub
description: Keep one hub artifact for each feature, with a tab for each skill and one file for each page. Use when a skill publishes a page for a feature, after you build a PR from a plan, and for /hub.
argument-hint: [feature]
---

# Hub

One artifact holds all the pages of one feature. A feature can have many branches and PRs.

- **Find.** Name the feature in two to four words from its goal. Title the hub `Hub: <feature>`. Find it with `list_artifacts` and the query `Hub:`. If none matches, create it. If more than one can match, ask me.
- **Tabs.** `index.html` holds only these tabs, in this order. Add a tab only when it has content. Add no overview or summary.
  - `Analyze & ground`: `analyze.html`, `ground.html`.
  - `Spec`: `spec.html`.
  - `PR plans`: for each PR, its status, link and key deviations, then `pr-<n>-plan.html` if it is `deep`.
  - `Screenshots`: `pr-<n>-screenshots.html`.
- **Files.** `<n>` is the PR's place in the plan. Show each file in an `<iframe src>` by relative path, in a tall frame. Let `#<file name without .html>` in the hub link open that page.
- **Publish.** Call `list_files`, then send only your changed files with `publish_files` in patch mode. Change `index.html` only for a new page or PR status. If an old hub has embeds, keep them.
- **Done.** After you build a PR from a plan, set its status to `done` in `PR plans`. Compare the diff with the plan you built from: the deep plan if there is one, otherwise the spec. If you used the spec, name it as the plan. Highlight each key deviation: what the plan said, what you did, and why. A deviation is key if it changes behavior, design, scope or a later PR. If it changes a later PR, name that PR. If there is none, write `No key deviations`.
- **Report.** Give me the hub link. Tell me that each person who gets it sees every page.
