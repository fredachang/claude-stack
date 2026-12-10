---
name: analyze
description: Analyze the current state of some code and show it as a draggable whiteboard artifact. Use for /analyze, "how does X work today", or before planning a change.
argument-hint: <area, feature or question>
model: fable
---

# Analyze

Describe how the code works today. Change nothing: no edits, no branches, no fixes.

## Steps

1. **Scope it.** Restate the area or question in one line, and what I most want to learn from it. With no argument, use the current branch's diff against trunk, or ask.
2. **Explore.** Read the code yourself when it is a handful of files. For a wider area, spawn `Explore` agents in one message, one per distinct part, and ask each for file pointers and conclusions, not dumps.
3. **Find the five things.**
   - **Entry points.** Where a user action, request, event or job enters.
   - **Flow.** The path from entry to side effect, in order.
   - **Data shapes.** The types, tables and events involved, and who owns each.
   - **Boundaries.** External services, other packages, and what crosses them.
   - **Friction.** Duplication, two ways to do one thing, hidden state, misleading names. Only what you saw in code.
4. **Draw it.** Publish a whiteboard artifact (call the artifacts `guide` first and start from the Whiteboard type).
   - A note at the top with the question and what I most want to learn, per the `intent` skill.
   - One block per module, function or table that matters. Label it in domain words, with its file path underneath.
   - Arrows for calls and data flow, labelled with what moves along them.
   - One section per layer or boundary, such as UI, server, jobs, database, external.
   - Mark friction points in a distinct colour.
   - Leave out anything a reader would not miss. Aim for under 25 blocks.
5. **Reply.** Under 12 lines: the flow in a sentence or two, the friction points, `file:line` pointers for each, and the whiteboard link.

## Rules

- Every claim comes from code you read. Mark anything inferred as inferred.
- Describe what is, not what should be. Recommendations belong in `/spec`.
