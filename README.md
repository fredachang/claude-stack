# claude-stack

My skills, agent and instructions for Claude Code, used in every repo.

| Name | Kind | Use |
| --- | --- | --- |
| `/intent` | skill | Restates my goal and ranked priorities before work, and puts them at the top of every plan and PR. |
| `/analyze` | skill | How the code works today, as a whiteboard. |
| `/ground` | skill | What a specification or government rule says, from the primary source: a plain answer first, quoted evidence underneath, gaps named. |
| `/scope` | skill | Key product decisions, a PRD, an out of scope list and mocks of UX or UI changes, as an artifact for my approval. |
| `/spec` | skill | A stack of small PRs with key decisions and a high-level design, as an artifact. |
| `/execute` | skill | Engineering principles and code preferences. Loads itself when coding. |
| `clean` | agent | Independent review and cleanup of the current branch. |
| `/test` | skill | A test engineer: adds tests for critical flows, and moves or removes tests that are redundant or at the wrong level. |
| `/flow` | skill | Restate the intent, ground, analyze, scope, plan, wait for go, then build and clean each PR. Each PR description opens with its description and intent from the plan. |
| `/hub` | skill | One artifact for each feature, with a live tab for each analysis, scope, mock, plan and screenshot page. |
| `/dummie` | skill | Re-explain the last response simply. |
| `/pr-screenshots` | skill | Mobile and desktop screenshots on a private artifact page, linked from the PR. |
| `/audit` | skill | Code review, then independent verification and a fix for each important finding. |
| `audit-verifier` | agent | Checks one review finding and proposes a fix. Used by `/audit`. |

## How they fit together

Square boxes are skills, rounded boxes are agents. A solid arrow hands work to the next step. A dotted arrow means "loads". `/dummie` stands alone. The second line of a box is the model of that step. Outside `/flow`, `/scope`, `/spec` and `/execute` restate the intent themselves.

```mermaid
flowchart TD
  instructions["CLAUDE.md"]
  dummie["/dummie"]

  subgraph pipeline["/flow runs these in order"]
    intent["/intent<br/>Fable"]
    ground["/ground<br/>session model"]
    analyze["/analyze<br/>Fable"]
    scope["/scope<br/>Fable"]
    spec["/spec<br/>Fable"]
    execute["/execute<br/>session model"]
    clean(["clean<br/>session model"])
    screenshots["/pr-screenshots<br/>session model"]

    intent -->|my goal and priorities| ground
    ground -->|what the rules say, when a rule drives the change| analyze
    analyze -->|the rules and how the code works today| scope
    scope -->|the scope, after my approval| spec
    spec -->|the plan, after my go| execute
    execute -->|each built PR| clean
    clean -->|PRs that change UI| screenshots
  end

  subgraph checking["/audit runs these in order"]
    review["code-review, built into Claude Code<br/>session model"]
    verifier(["audit-verifier<br/>session model"])

    review -->|one per important finding| verifier
  end

  instructions -.->|before any code| execute
  instructions -.->|PR changes UI| screenshots
  clean -.->|reads the same preferences| execute
```

## Model selection

The `model` line in the frontmatter of a skill or an agent sets its model. A step without that line runs on the session model, which is the model of the chat.

| Step | Model | Why |
| --- | --- | --- |
| `/intent`, `/analyze`, `/scope`, `/spec` | Fable | These steps set the direction of the change, so an error here costs the most. |
| `/ground`, `/execute`, `/pr-screenshots`, `/hub`, `/flow`, `/audit`, `/dummie` | Session model | No `model` line. |
| `clean`, `audit-verifier` | Session model | No `model` line. An agent uses the model of the chat that spawns it. |

To change a model, edit the `model` line in `skills/<name>/SKILL.md` or `agents/<name>.md`.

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
- What a restatement or a PR's intent must say: edit `skills/intent/SKILL.md`.
- What a scope must say: edit `skills/scope/SKILL.md`.
- What a plan must say: edit `skills/spec/SKILL.md`.
- A new skill: add `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then `./link.sh`.
