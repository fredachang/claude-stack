---
name: analyze
description: Analyze the current state of some code and show it as a draggable whiteboard artifact. Use for /analyze, "how does X work today", or before planning a change.
argument-hint: <area, feature or question>
model: fable
---

# Analyze

Describe how the code works today. Change nothing.

- Read the code. For a wide area, spawn parallel `Explore` agents for conclusions with file pointers.
- Find the entry points, flow, data shapes, boundaries and friction.
- Publish a whiteboard (artifacts `guide` first, Whiteboard type): intent note on top, one block per module with its path, labelled arrows, friction in a distinct colour, under 25 blocks.
- Reply in under 12 lines: the flow, the friction, `file:line` pointers and the link.
- Base every claim on code you read and mark inferences. Recommendations belong in `/spec`.
