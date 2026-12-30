---
name: analyze
description: Analyze the current state of some code and show it as an artifact. Use for /analyze, "how does X work today", or before planning a change.
argument-hint: <area, feature or question>
model: fable
---

# Analyze

Describe how the code works today. Change nothing.

- **Read.** Read the code. For a wide area, spawn parallel `Explore` agents for conclusions with file pointers.
- **Find.** Find the entry points, flow, data shapes and boundaries.
- **Publish.** Show the high-level architecture succinctly on a page (artifacts `guide` first). For a feature, publish it as `analyze.html` in the hub per `hub`. Otherwise, publish it as its own artifact.
- **Evidence.** Base every claim on code you read and mark inferences. Recommendations belong in `/spec`.
