---
name: audit
description: Run Claude's code review, independently verify each important finding with a fresh agent, and report problem and fix per finding as high, medium and low. Use for /audit.
disable-model-invocation: true
argument-hint: [effort] [pr-number | branch | path]
---

# Audit

Review, verify, then report. Edit nothing. This skill stands alone: do not load or follow my other skills while running it.

## Steps

1. **Review.** Invoke the `code-review` skill through the `Skill` tool. Pass the effort level first, then the target. Effort defaults to `high`; use `max` or `ultra` only when I typed it. The target defaults to the current branch's diff. Never pass `--fix` or `--comment`.
2. **Sort.** List every finding with its file, line and claim.
   - **To verify:** anything the review marks important, and anything that claims a correctness bug, a security or data-loss risk, a missing auth check, or a behavior or API change. Unsure counts as important.
   - **Minor:** naming, dead code, simplifications, convention nits. These skip verification.
3. **Verify in parallel.** Spawn one fresh `finding-verifier` agent per finding to verify, all in one message. Give each only: the claim in one or two sentences, the file and line, and the base and head to diff. Do not pass the review's reasoning, its confidence, or the other findings. Cap it at eight agents, most serious first, and name any finding left unverified.
4. **Rank.** Set priority from the verifier's evidence, not from the review's label.
   - **High.** Confirmed, and it breaks correctness, security or data for real users, or it blocks merge.
   - **Medium.** Confirmed but narrow: an edge case, a degraded path, a maintainability problem that will cause bugs.
   - **Low.** Minor findings, and anything a verifier could not settle either way.
   - **Dismissed.** A verifier disproved it.
5. **Report.** In chat, grouped under `High`, `Medium`, `Low`, most serious first within each. For every finding:
   - **Problem.** What goes wrong and for whom, with `file:line`.
   - **Evidence.** The reproduction, failing test or code path the verifier gave. Low findings that skipped verification say `not verified`.
   - **Fix.** The proposed change as a short code sketch, and what it could break.

   Then `Dismissed`, one line each with the reason. Open the report with a single line of counts, and close it by asking which fixes to apply.

## Rules

- No edits, no commits, no PR comments. Fixes are applied only after I pick them.
- Do not soften or drop a finding because its verifier was unsure. Say it is unsettled.
- Do not add findings of your own. If a verifier reports a new problem it found on the way, include it and mark it `found during verification`.
