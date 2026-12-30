# claude-stack

My skills, agents and instructions for Claude Code, used in every repo.

| Name | Kind | Use |
| --- | --- | --- |
| `ticket` | skill | Used only by `/flow` and `/spec`. Finds the Linear ticket for the work, or creates one when work starts. Names the branch after it and links it from the hub and the PR. |
| `/analyze` | skill | How the code works today, as a whiteboard. |
| `/ground` | skill | What a specification or government rule says, from the primary source: a plain answer first, quoted evidence underneath, gaps named. |
| `/spec` | skill | A stack of small PRs with key decisions and a high-level design, as a doc that you can edit and comment on, shown in the feature hub. |
| `/execute` | skill | Engineering principles and code preferences. Loads itself when coding. |
| `/flow` | skill | Find the ticket, ground, analyze, plan, wait for go, then build each PR. |
| `/hub` | skill | One artifact for each feature, with a tab for each skill: analyze and ground, the spec doc, deep PR plans, and screenshots. |
| `/distil` | skill | Any content rephrased briefly: why, what, how, with no repeats. |
| `/topline` | skill | Any content in up to three sentences that orient the reader. |
| `/pr-screenshots` | skill | Mobile and desktop screenshots on a private page, in the feature hub if there is one, linked from the PR. |
| `/audit` | skill | Code review, then independent verification and a fix for each important finding. |
| `/tune` | skill | Turns your corrections in a session into proposed skill changes, then opens a PR. |
| `audit-verifier` | agent | Checks one review finding and proposes a fix. Used by `/audit`. |
| `pr-planner` | agent | Investigates one `deep` PR and returns a detailed build plan. Used by `/spec` just before the build. |

## How they fit together

Square boxes are skills, rounded boxes are agents. A solid arrow hands work to the next step. A dotted arrow means "loads". `/distil`, `/topline` and `/tune` stand alone. The second line of a box is the model of that step.

```mermaid
flowchart TD
  instructions["CLAUDE.md"]
  distil["/distil"]
  topline["/topline"]
  tune["/tune"]

  subgraph pipeline["/flow runs these in order"]
    ticket["ticket<br/>session model"]
    ground["/ground<br/>session model"]
    analyze["/analyze<br/>Fable"]
    spec["/spec<br/>Fable"]
    planner(["pr-planner<br/>Fable"])
    execute["/execute<br/>session model"]
    screenshots["/pr-screenshots<br/>session model"]

    ticket -->|the ticket, if one exists| ground
    ground -->|what the rules say, when a rule drives the change| analyze
    analyze -->|the rules and how the code works today| spec
    spec -->|light PR, after my go| execute
    spec -->|deep PR, after my go| planner
    planner -->|the detailed plan, checked against the spec| execute
    execute -->|PRs that change UI| screenshots
  end

  subgraph checking["/audit runs these in order"]
    review["code-review, built into Claude Code<br/>session model"]
    verifier(["audit-verifier<br/>session model"])

    review -->|one per important finding| verifier
  end

  spec -.->|if used without /flow| ticket
  instructions -.->|before any code| execute
  instructions -.->|PR changes UI| screenshots
```

## Model selection

The `model` line in the frontmatter of a skill or an agent sets its model. A step without that line runs on the session model, which is the model of the chat.

| Step | Model | Why |
| --- | --- | --- |
| `/analyze`, `/spec`, `pr-planner` | Fable | These steps set the direction of the change, so an error here costs the most. |
| `ticket`, `/ground`, `/execute`, `/pr-screenshots`, `/hub`, `/flow`, `/audit`, `/distil`, `/topline`, `/tune` | Session model | No `model` line. |
| `audit-verifier` | Session model | No `model` line. An agent uses the model of the chat that spawns it. |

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

- A preference: edit `skills/execute/SKILL.md`.
- What a plan must say: edit `skills/spec/SKILL.md`.
- A new skill: add `skills/<name>/SKILL.md` with `name` and `description` frontmatter, then `./link.sh`.
- To test `/distil`, `/topline` or `/spec`: see `evals/README.md`.
