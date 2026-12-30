---
name: scope
description: Settle the key product decisions for a feature, write a PRD and an out of scope list, and mock any UX or UI change for my approval. Use for /scope, and before spec.
argument-hint: <what to build or change>
model: fable
---

# Scope

The scope is the deliverable. Write no production code.

- **Start.** Start from the intent and analysis in chat; otherwise follow `intent` and read the code.
- **Decisions.** Settle the key product decisions first: what the user sees and does.
- **PRD.** Write a PRD for the feature from these decisions: a table with two columns, requirement and priority. Write each requirement as one short sentence. Give each a priority of high, medium or low.
- **Out of scope.** Put anything that is not in the requirements in an out of scope section.
- **Mocks.** If the feature changes UX or UI, mock those changes (`guide` with intent `design` first).
- **Publish.** Publish an artifact (`guide` first): intent, product decisions, PRD, out of scope, a link to each mock. Add it and each mock to the feature hub per `hub`.
- **Report.** In chat give the link and ask open questions with the question tool, max four, recommendation first. Wait for my approval before `spec`.
