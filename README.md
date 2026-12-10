# claude-stack

My skills, agent and instructions for Claude Code, used in every repo.

| Name | Kind | Use |
| --- | --- | --- |
| `/intent` | skill | Restates my goal and ranked priorities before work, and puts them at the top of every plan and PR. |
| `/analyze` | skill | How the code works today, as a whiteboard. |
| `/spec` | skill | A stack of independently deployable PRs, each with its own intent, as an artifact. |
| `/execute` | skill | Engineering principles and code preferences. Loads itself when coding. |
| `clean` | agent | Independent review and cleanup of the current branch. |
| `/flow` | skill | Analyze, plan, wait for go, then build and clean each PR. Each PR description opens with its intent. |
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
  intent["/intent"]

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
  spec -.->|restate first, intent per PR| intent
  execute -.->|restate first| intent
  instructions -.->|PR changes UI| screenshots
  clean -.->|reads the same preferences| execute
```

## Where intent shows up

`/intent` restates my goal, ranked priorities (must / matters / don't care), the trade-off it will make, what is out of scope and its least sure guess. It only stops for my answer when that guess would change the approach. The intent then travels with the work:

| Where | What it carries |
| --- | --- |
| Chat, before any work | The full restatement, under 10 lines. |
| `/analyze` whiteboard | A note at the top: the question and what I most want to learn. |
| `/spec` plan | An Intent block above the stack diagram, and an Intent field on every PR. |
| PR description | `## Intent` first, from the plan, corrected if the build changed it. |
| Final report | Which priority won each trade-off. |

## Install

```sh
git clone https://github.com/fredachang/claude-stack.git ~/claude-stack
~/claude-stack/link.sh
```

The first line is only needed on a new machine. `link.sh` symlinks everything into `~/.claude`. Edits to existing files apply straight away. Rerun it after adding a new skill or agent.

## Change something

- A preference: edit `skills/execute/SKILL.md`. The `clean` agent reads the same file.
- What a restatement or a PR's intent must say: edit `skills/intent/SKILL.md`.
- A new skill: add `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then `./link.sh`.
