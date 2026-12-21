#!/bin/sh
# Fail if a skill folder has more than MAX_SKILL_CHARS characters in all its files together.
# With --staged, read the files from the git index, not the working tree.
set -eu
MAX_SKILL_CHARS=2000
export LC_ALL=en_US.UTF-8 # wc -m counts bytes, not characters, in the C locale
cd "$(dirname "$0")/.."

is_over=false
for skill_dir in skills/*/; do
  skill_dir=${skill_dir%/}
  if [ "${1:-}" = --staged ]; then
    chars=$(git ls-files -z -- "$skill_dir" | xargs -0 -I{} git show ":{}" | wc -m)
  else
    chars=$(git ls-files -z --cached --others --exclude-standard -- "$skill_dir" |
      xargs -0 -I{} sh -c '[ ! -f "$1" ] || cat "$1"' _ {} | wc -m)
  fi
  chars=$((chars))
  if [ "$chars" -gt "$MAX_SKILL_CHARS" ]; then
    echo "$skill_dir has $chars characters in all its files. The limit is $MAX_SKILL_CHARS." >&2
    is_over=true
  fi
done

if [ "$is_over" = true ]; then
  exit 1
fi
