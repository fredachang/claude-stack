# claude-stack

My skills, agent and instructions for Claude Code, used in every repo.

| Name | Kind | Use |
| --- | --- | --- |
| `/intent` | skill | Restates my goal and ranked priorities before work, and puts them at the top of every plan and PR. |
| `/analyze` | skill | How the code works today, as a whiteboard. |
| `/ground` | skill | What a specification or government rule says, from the primary source: a plain answer first, quoted evidence underneath, gaps named. |
| `/spec` | skill | A stack of independently deployable PRs, each with its own intent, as an artifact. |
| `/execute` | skill | Engineering principles and code preferences. Loads itself when coding. |
| `clean` | agent | Independent review and cleanup of the current branch. |
| `/flow` | skill | Restate the intent, analyze, ground, plan, wait for go, then build and clean each PR. Each PR description opens with its intent. |
| `/dummie` | skill | Re-explain the last response simply. |
| `/pr-screenshots` | skill | Mobile and desktop screenshots on a private artifact page, linked from the PR. |
| `/audit` | skill | Code review, then independent verification and a fix for each important finding. |
| `audit-verifier` | agent | Checks one review finding and proposes a fix. Used by `/audit`. |

## How they fit together

Square boxes are skills, rounded boxes are agents. A solid arrow hands work to the next step. A dotted arrow means "loads". `/dummie` stands alone. Outside `/flow`, `/spec` and `/execute` restate the intent themselves.

```mermaid
flowchart TD
  instructions["CLAUDE.md"]
  dummie["/dummie"]

  subgraph pipeline["/flow runs these in order"]
    intent["/intent"]
    analyze["/analyze"]
    ground["/ground"]
    spec["/spec"]
    execute["/execute"]
    clean(["clean"])
    screenshots["/pr-screenshots"]

    intent -->|my goal and priorities| analyze
    intent -->|my goal and priorities| ground
    analyze -->|how the code works today| spec
    ground -->|what the rules say, when a rule drives the change| spec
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

## Change something

- A preference: edit `skills/execute/SKILL.md`. The `clean` agent reads the same file.
- What a restatement or a PR's intent must say: edit `skills/intent/SKILL.md`.
- How replies and outputs are written: the Writing section of `CLAUDE.md`. It is a trial of Simplified Technical English.
- A new skill: add `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then `./link.sh`.
