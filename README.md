# claude-stack

My skills, agent and instructions for Claude Code, used in every repo.

| Name | Kind | Use |
| --- | --- | --- |
| `/analyze` | skill | How the code works today, as a whiteboard. |
| `/spec` | skill | A stack of independently deployable PRs, as an artifact. |
| `/execute` | skill | Engineering principles and code preferences. Loads itself when coding. |
| `clean` | agent | Independent review and cleanup of the current branch. |
| `/flow` | skill | Analyze, plan, wait for go, then build and clean each PR. |
| `/dummie` | skill | Re-explain the last response simply. |
| `/pr-screenshots` | skill | Mobile and desktop screenshots on a private artifact page, linked from the PR. |
| `/audit` | skill | Code review, then independent verification and a fix for each important finding. |
| `audit-verifier` | agent | Checks one review finding and proposes a fix. Used by `/audit`. |

## How they fit together

Square boxes are skills, rounded boxes are agents. A solid arrow means "loads or spawns". `/dummie` stands alone.

```mermaid
flowchart TD
  instructions["CLAUDE.md"]

  flow["/flow"]
  analyze["/analyze"]
  spec["/spec"]
  execute["/execute"]
  screenshots["/pr-screenshots"]
  audit["/audit"]
  dummie["/dummie"]

  clean(["clean"])
  verifier(["audit-verifier"])

  review["code-review, built into Claude Code"]

  instructions -->|before any code| execute
  instructions -->|PR changes UI| screenshots

  flow -->|first| analyze
  flow -->|then plan| spec
  flow -->|build each PR| execute
  flow -->|after each build| clean
  flow -->|PR changes UI| screenshots
  analyze -.->|analysis feeds the plan| spec
  clean -->|preloads| execute

  audit -->|runs| review
  audit -->|one per finding| verifier
```

## Install

```sh
git clone https://github.com/fredachang/claude-stack.git ~/claude-stack
~/claude-stack/link.sh
```

The first line is only needed on a new machine. `link.sh` symlinks everything into `~/.claude`. Edits to existing files apply straight away. Rerun it after adding a new skill or agent.

## Change something

- A preference: edit `skills/execute/SKILL.md`. The `clean` agent reads the same file.
- A new skill: add `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then `./link.sh`.
