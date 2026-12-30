#!/bin/sh
# Fail if a skill folder has more than MAX_SKILL_CHARS characters in all its files together.
# skills/spec has a higher limit.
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
  max_chars=$MAX_SKILL_CHARS
  [ "$skill_dir" != skills/spec ] || max_chars=3000
  if [ "$chars" -gt "$max_chars" ]; then
    echo "$skill_dir has $chars characters in all its files. The limit is $max_chars." >&2
    is_over=true
  fi
done

if [ "$is_over" = true ]; then
  exit 1
fi
