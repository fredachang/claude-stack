---
name: hub
description: Keep one hub artifact for each feature, with a tab for each skill and one file for each page. Use when a skill publishes a page for a feature, after you build a PR from a plan, and for /hub.
argument-hint: [feature]
---

# Hub

One artifact holds all the pages of one feature. A feature can have many branches and PRs.

- **Find.** Name the feature in two to four words from its goal. Title the hub `Hub: <feature>`. Find it with `list_artifacts` and the query `Hub:`. If none matches, create it. If more than one can match, ask me.
- **Tabs.** `index.html` holds only the `ticket` line and these tabs, in this order. Add a tab only when it has content. Add no overview or summary.
  - `Analyze & ground`: `analyze.html`, `ground.html`.
  - `Spec`: `spec.html`.
  - `Deep PR plans`: `pr-<n>-plan.html`, only for `deep` PRs.
  - `Screenshots`: `pr-<n>-screenshots.html`.
- **Files.** `<n>` is the PR's place in the plan. Show each file in an `<iframe src>` by relative path, in a tall frame. Let `#<file name without .html>` in the hub link open that page.
- **Publish.** Call `list_files`, then send only your changed files with `publish_files` in patch mode. Change `index.html` only for a new page. If an old hub has embeds, keep them.
- **Done.** After you build a PR from a plan, set its status to `done` and add its link in the PR list of `spec.html`. Compare the diff with the plan you built from: `pr-<n>-plan.html` if the PR is `deep`, otherwise `spec.html`. In that same file, highlight each key deviation in one line, next to the PR or step it changes. Key has the same meaning as in the **Decisions** step of `spec`. If there is none, add nothing.
- **Fresh.** If I change a decision, or a finding breaks one or a later PR, have a background `sonnet` agent fix the page now. Batch other changes until the PR is open. Run one such agent at a time. Never delay a gate or commit. Wait for it before my go or a `pr-planner` run.
- **Report.** Give me the hub link.
