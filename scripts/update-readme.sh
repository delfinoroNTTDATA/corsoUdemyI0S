#!/bin/bash
# Regenerates the part of README.md between the PROJECTS:START / PROJECTS:END
# markers from the Xcode projects found in the "section */" folders.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
README="$ROOT/README.md"
START="<!-- PROJECTS:START -->"
END="<!-- PROJECTS:END -->"

grep -qF "$START" "$README" && grep -qF "$END" "$README" || {
  echo "update-readme: markers not found in README.md, skipping" >&2
  exit 0
}

cd "$ROOT"

# Every folder "section N/<Project>" that contains a .xcodeproj, sorted by section number.
projects=$(find section\ * -maxdepth 2 -name '*.xcodeproj' -type d 2>/dev/null \
  | sed 's|/[^/]*\.xcodeproj$||' | sort -t' ' -k2,2n -k3 | uniq)

table="| Section | Project | Description |
|---------|---------|-------------|"
tree="."
prev_section=""

while IFS= read -r dir; do
  [ -z "$dir" ] && continue
  section="${dir%%/*}"
  name="${dir#*/}"
  storyboard="$dir/$name/Base.lproj/Main.storyboard"

  desc="iOS app."
  project_readme="$dir/README.md"
  if [ -f "$project_readme" ]; then
    # First paragraph after the title of the project's own README.
    desc=$(awk 'NR > 1 && NF { print; exit }' "$project_readme" | sed 's/|/\\|/g')
  elif [ -f "$storyboard" ]; then
    label=$(grep -o 'text="[^"]*"' "$storyboard" | head -1 | sed 's/text="\(.*\)"/\1/' || true)
    image=$(grep -o 'image="[^"]*"' "$storyboard" | head -1 | sed 's/image="\(.*\)"/\1/' || true)
    if [ -n "$label" ] && [ -n "$image" ]; then
      desc="Shows the \"$label\" label and the $image image."
    elif [ -n "$label" ]; then
      desc="Shows the \"$label\" label."
    elif [ -n "$image" ]; then
      desc="Shows the $image image."
    fi
  fi

  link="${dir// /%20}/"
  pretty_section="$(echo "${section:0:1}" | tr '[:lower:]' '[:upper:]')${section:1}"
  table="$table
| $pretty_section | [$name]($link) | $desc |"

  if [ "$section" != "$prev_section" ]; then
    tree="$tree
├── $section/"
    prev_section="$section"
  fi
  tree="$tree
│   └── $name/
│       ├── README.md   # what the app does and what it covers
│       ├── $name.xcodeproj
│       └── $name/   # Swift sources, storyboards, assets"
done <<< "$projects"

block="$START
## Projects

$table

Each project folder has its own \`README.md\` with the iOS concepts it covers; the descriptions above come from there.

All projects are built with Swift, UIKit and Storyboards (\`Main.storyboard\`, \`AppDelegate\`, \`SceneDelegate\`, \`ViewController\`), with images managed in \`Assets.xcassets\`.

## Repository structure

\`\`\`
$tree
\`\`\`
$END"

tmp=$(mktemp)
BLOCK="$block" awk -v start="$START" -v end="$END" '
  $0 == start { print ENVIRON["BLOCK"]; skip = 1; next }
  $0 == end   { skip = 0; next }
  !skip       { print }
' "$README" > "$tmp"

if ! cmp -s "$tmp" "$README"; then
  cat "$tmp" > "$README"
  echo "update-readme: README.md updated"
fi
rm -f "$tmp"
