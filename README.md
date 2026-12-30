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

Square boxes are skills, rounded boxes are agents. A solid arrow hands work to the next step. A dotted arrow means "loads". `/dummie` stands alone.

```mermaid
flowchart TD
  instructions["CLAUDE.md"]
  dummie["/dummie"]

  subgraph pipeline["/flow runs these in order"]
    analyze["/analyze"]
    spec["/spec"]
    execute["/execute"]
    clean(["clean"])
    screenshots["/pr-screenshots"]

    analyze -->|how the code works today| spec
    spec -->|the plan, after my go| execute
    execute -->|each built PR| clean
    clean -->|PRs that change UI| screenshots
  end

  subgraph checking["/audit runs these in order"]
    review["code-review, built into Claude Code"]
    verifier(["audit-verifier"])

    review -->|one per important finding| verifier
  end

  instructions -.->|before any code| execute
  instructions -.->|PR changes UI| screenshots
  clean -.->|reads the same preferences| execute
```

## Install

```sh
git clone https://github.com/fredachang/claude-stack.git ~/claude-stack
~/claude-stack/link.sh
```

The first line is only needed on a new machine. `link.sh` symlinks everything into `~/.claude`. Edits to existing files apply straight away. Rerun it after adding a new skill or agent.

## Update

To pick up changes pushed from another machine:

```sh
cd ~/claude-stack
git pull --rebase
./link.sh
```

`~/.claude` only holds symlinks into this folder, so the pull is the update. `link.sh` is only needed when the pull added a new skill or agent. Commit or discard local edits first, or the pull will stop. Sessions already open may keep the old version until restarted.

## Change something

- A preference: edit `skills/execute/SKILL.md`. The `clean` agent reads the same file.
- A new skill: add `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then `./link.sh`.
