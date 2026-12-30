#!/bin/sh
# Symlink this repo's skills, agents and CLAUDE.md into ~/.claude. Safe to rerun after adding a skill or agent.
set -eu
stack_dir="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"

link() {
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "skipped $2: a real file is already there" >&2
    return
  fi
  ln -sfn "$1" "$2"
  echo "linked $2"
}

for skill_dir in "$stack_dir"/skills/*/; do
  link "${skill_dir%/}" "$HOME/.claude/skills/$(basename "$skill_dir")"
done
for agent_file in "$stack_dir"/agents/*.md; do
  link "$agent_file" "$HOME/.claude/agents/$(basename "$agent_file")"
done
link "$stack_dir/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
git -C "$stack_dir" config core.hooksPath hooks
