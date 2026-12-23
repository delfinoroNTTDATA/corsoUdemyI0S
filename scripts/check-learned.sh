#!/bin/bash
# Fails if a project in a "section */" folder is not mentioned in the
# "What I've learned so far" section of README.md.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

# Text of the section: from its heading to the next "## " heading or the PROJECTS marker.
learned=$(awk '
  /^## What I.ve learned so far/ { on = 1; next }
  on && (/^## / || /^<!-- PROJECTS:START -->/) { exit }
  on { print }
' README.md)

if [ -z "$learned" ]; then
  echo "check-learned: README.md has no \"## What I've learned so far\" section" >&2
  exit 1
fi

missing=""
while IFS= read -r dir; do
  [ -z "$dir" ] && continue
  name="${dir#*/}"
  # "All projects" / "every later project" rows do not count: each project must be named.
  grep -qF "$name" <<< "$learned" || missing="$missing
  - $name ($dir)"
done < <(find section\ * -maxdepth 2 -name '*.xcodeproj' -type d 2>/dev/null \
  | sed 's|/[^/]*\.xcodeproj$||' | sort -t' ' -k2,2n -k3 | uniq)

if [ -n "$missing" ]; then
  echo "check-learned: these projects are not in \"What I've learned so far\" in README.md:$missing" >&2
  echo "Add a row (or the project name to an existing row) and commit again." >&2
  exit 1
fi
