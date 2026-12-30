# Evals

Fixed inputs to test the `/distil`, `/topline` and `/spec` skills after a change.

## Distil and topline

The files in `scenarios/` are made-up explainers for engineers on AI attacks. Their research claims are not checked. Do not edit them, so that runs stay comparable.

Ask Claude Code:

> Run `/distil` and `/topline` over each file in `evals/scenarios/`, each skill in a fresh agent. Show each original beside its results.

## Spec

`spec/scenarios/` has the inputs for `/spec`. `spec/expected/` has the pass criteria, with the same file name.

Ask Claude Code:

> Run the `spec` skill on each file in `evals/spec/scenarios/`, each in a fresh agent. Do not let that agent read `evals/spec/expected/`. Write `spec.html` to a temporary folder and do not publish it. Then score each result against its pass criteria in a second fresh agent.
