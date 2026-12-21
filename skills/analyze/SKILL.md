---
name: analyze
description: Analyze the current state of some code and show it as an artifact. Use for /analyze, "how does X work today", or before planning a change.
argument-hint: <area, feature or question>
model: fable
---

# Analyze

Describe how the code works today. Change nothing.

- Read the code. For a wide area, spawn parallel `Explore` agents for conclusions with file pointers.
- Find the entry points, flow, data shapes and boundaries.
- Publish an artifact (artifacts `guide` first). Show the high-level architecture succinctly. Add it to the feature hub per `hub`.
- Base every claim on code you read and mark inferences. Recommendations belong in `/spec`.
