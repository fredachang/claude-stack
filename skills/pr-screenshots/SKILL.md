---
name: pr-screenshots
description: Publish mobile and desktop screenshots of a UI change to a private artifact page and link it from the PR description. Use when opening or updating a PR that changes UI, and for /pr-screenshots.
argument-hint: [pr-number]
---

# PR screenshots

Each UI PR links one private artifact page of its changed screens. Never commit images.

- **PR first.** Start only when the code is committed and the PR is open. If there is no PR, commit, push and open it first, with `Screenshots to follow` in the `## Screenshots` section.
- **Capture.** Run the app as the repo documents, in an isolated browser, with seed data only. Shoot each changed screen at 390px and 1440px, plus a before on the base branch. Save to the scratchpad.
- **Page.** Build `index.html` (artifacts `guide` pages topic first): title `PR #<number> screenshots: <PR title>`, one section per screen, mobile and desktop plus before and after side by side, one line on what changed.
- **Publish.** Publish with `publish_files`. Republish to the PR's existing page (`list_artifacts`) so the link holds. Add it to the feature hub per `hub`.
- **PR body.** Set the `## Screenshots` section of the PR body with `gh pr edit --body-file`: the link and the screen list. If capture or publish failed, say so there.
- **Report.** Give me the link. Remind me that only I can share it with reviewers.
