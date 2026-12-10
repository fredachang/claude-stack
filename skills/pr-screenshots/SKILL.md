---
name: pr-screenshots
description: Publish mobile and desktop screenshots of a UI change to a private artifact page and link it from the PR description. Use when opening or updating a PR that changes UI, and for /pr-screenshots.
argument-hint: [pr-number]
---

# PR screenshots

Every PR that changes UI links to one private artifact page showing the changed screens at mobile and desktop. Image files never go into the repo, on any branch.

## Steps

1. **Capture.** Run the app the way the repo documents, using its own run or verify skill when it has one. Use an isolated browser such as Playwright's Chromium, never my own browser profile. For each changed screen take two screenshots: mobile at 390px wide and desktop at 1440px wide. When the change alters an existing screen, take the same pair on the base branch for a before. Save them outside the repo, in the session scratchpad, with names like `matter-list-mobile-after.png`. Use seed or test data only, never real customer data.
2. **Build the page.** Call the artifacts `guide` first and read its pages topic. Write one `index.html` next to the images:
   - Title: `PR #<number> screenshots: <PR title>`.
   - One section per screen, named in the product's words.
   - Mobile and desktop side by side. Before and after side by side when there is a before.
   - One line under each screen saying what changed. Nothing else.
3. **Publish.** Use `publish_files` with the page and the images. It starts private to me. One page per PR: look for an existing one with `list_artifacts` and the PR number, and republish to it so the link stays the same.
4. **Link it.** Add or replace a `## Screenshots` section in the PR description with `gh pr edit <number> --body-file`, keeping the rest as it was. The section holds the artifact link and the list of screens it covers.
5. **Report.** Give me the artifact link, and remind me that reviewers cannot open it until I share the page with them, which only I can do.

## When it does not work

- **Could not run the app.** Say so under `## Screenshots` in the description. Do not skip the section silently.
- **Could not publish.** Leave the screenshots in the scratchpad, say they are pending under `## Screenshots`, and tell me the full folder path.
- **Later pushes change the UI again.** Retake the affected screenshots and republish to the same page.
