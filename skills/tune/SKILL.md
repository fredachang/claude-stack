---
name: tune
description: Improve claude-stack skills from the feedback in the current session, then open a PR. Use for /tune.
disable-model-invocation: true
argument-hint: [skill or concern to focus on]
---

# Tune

Turn my corrections in this session into skill changes, so that next time I correct less.

- **Read.** For each skill, agent or `CLAUDE.md` rule used, compare its current text with the chat and artifacts it produced. If the context was summarized, read the session transcript.
- **Corrections.** Find each time I steered: a reply, edit, comment, rerun, interrupt or denied call.
- **Cause.** For each, name one: rule missing, unclear, wrong, ignored, or skills badly chained. For an ignored rule, move or reword it. Do not repeat it.
- **Universal only.** Keep a change only if it helps in any repo and task: process, workflow or preference. Aim for less intervention and simple, direct output. If it names something from this session, generalize it or drop it.
- **Lean.** Prefer a cut or a rewrite to an addition. Fit the size limit.
- **Propose.** In chat, per change: the correction, the cause, the file, old and new text. List dropped items in one line each. If nothing qualifies, say so. Wait for my yes.
- **PR.** In a new worktree of `~/claude-stack` from `origin/main`, make only the approved changes. Update `README.md` if a skill's use or chain changes. Run `scripts/check-skill-size.sh`, commit, push, open the PR and give me the link. Do not merge it.
- **Private.** The repo is public. Put no session content in files, commits or the PR: no quotes, names or code.
