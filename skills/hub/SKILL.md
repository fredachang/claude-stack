---
name: hub
description: Keep one hub artifact for each feature, with a tab for each artifact of that feature, embedded live. Use after a skill publishes an artifact for a feature, after you build a PR from a plan, and for /hub.
argument-hint: [feature]
---

# Hub

One hub page collects the artifacts of one feature. A feature can have many branches and PRs.

- **Find.** Name the feature in two to four words from the intent goal. Title the hub `Hub: <feature>`. Find it with `list_artifacts` and the query `Hub:`. If none matches, create it. If more than one can match, ask me.
- **Tabs.** Give each artifact one tab: `Analysis`, `Scope`, `Mock: <screen>`, `Plan`, `Screenshots: PR #<number>`. Embed the artifact live (artifacts `guide` embedding topic first). Never copy its content. If a tab with the same name exists, replace its embed. The child artifact keeps its own versions.
- **Overview.** Keep `Overview` as the first tab: the intent, each PR with its branch, status and link, and the open decisions.
- **Done.** After you build a PR from a plan, compare the diff with its plan. In `Overview`, set the PR status to `done`. Under the PR, list each deviation: what the plan said, what you did, and why. If there is none, write `No deviations`. If a deviation changes a later PR, name that PR.
- **Report.** Give me the hub link. Tell me to share each child artifact with each person who gets the hub.
