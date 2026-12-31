---
name: pr-screenshots
description: Publish mobile and desktop screenshots of a UI change to a private artifact and link it from the PR description. Use when a PR opens with UI changes or gets new ones, and for /pr-screenshots. Not for a behaviour change that looks the same.
argument-hint: [pr-number]
---

# PR screenshots

A UI change makes a screen look different. If only behaviour changes, stop and add no `## Screenshots` section. Never commit images.

- **PR first.** Start only when the code is committed and the PR is open. If there is no PR, commit, push and open it first, with `Screenshots to follow` in the `## Screenshots` section.
- **Later pushes.** Capture without a question only the first time. After a later UI change, name the changed screens and ask me to refresh. Until I say yes, add `Screenshots show <sha>. The UI changed later.` to `## Screenshots`. On yes, take only those screens and remove the line.
- **Capture.** Run the app as the repo documents, in an isolated browser, with seed data only. Shoot each changed screen at 390px and 1440px, plus a before on the base branch. Save to the scratchpad.
- **Page.** Build `pr-<n>-screenshots.html` for the feature hub, or `index.html` if the PR has no feature (artifacts `guide` pages topic first): title `PR #<number> screenshots: <PR title>`, one section per screen, mobile and desktop plus before and after side by side, one line on what changed.
- **Publish.** Publish the page and its images with `publish_files`, to the hub per `hub`. Start each image name with `pr-<n>-`. If the PR has no feature, use its own artifact, and republish to it (`list_artifacts`) so the link holds.
- **PR body.** Set the `## Screenshots` section of the PR body with `gh pr edit --body-file`: the link (`<hub link>#pr-<n>-screenshots` in a hub) and the screen list. If capture or publish failed, say so there.
- **Report.** Give me the link. Remind me that only I can share it with reviewers, and that a shared hub shows every page.
