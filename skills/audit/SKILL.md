---
name: audit
description: Run Claude's code review, independently verify each important finding with a fresh agent, and report problem and fix per finding as high, medium and low. Use for /audit.
disable-model-invocation: true
argument-hint: [effort] [pr-number | branch | path]
---

# Audit

Review, verify, report. Edit nothing. Do not load my other skills.

- **Review.** Run `code-review` with the `Skill` tool: effort first (default `high`; `max` or `ultra` only if I typed it), then the target (default: branch diff). Never pass `--fix` or `--comment`.
- **Verify.** Verify each serious finding (correctness, security, data loss, auth, API change; unsure counts) with one fresh `audit-verifier` each, in one message, max eight. Give each only the claim, `file:line`, base and head.
- **Rank.** Rank on verifier evidence: High breaks real users or blocks merge, Medium is narrow, Low is minor or unsettled, Dismissed is disproved.
- **Hands off.** Do not soften unsettled findings or add your own. Mark verifier extras `found during verification`.
- **Report.** Report in chat: a line of counts, then per finding the problem with `file:line`, the evidence or `not verified`, and a fix sketch. One line per dismissed finding. End by asking which fixes to apply.
