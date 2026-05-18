#!/usr/bin/env bash
#
# wizzielyn — patch an existing project
#
# Adds the SDLC methodology document set to an existing project. Any file that
# already exists in the target is LEFT UNTOUCHED — this script never overwrites.
# Safe to re-run.
#
# Usage:  ./patch-project.sh [path-to-existing-project]
#         (if the path is omitted, you are prompted for it)
#
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
template_dir="$script_dir/template"

if [[ ! -d "$template_dir" ]]; then
  echo "error: template directory not found at $template_dir" >&2
  exit 1
fi

target="${1:-}"
if [[ -z "$target" ]]; then
  read -r -p "Existing project path: " target
fi
target="${target/#\~/$HOME}"
if [[ -z "$target" || ! -d "$target" ]]; then
  echo "error: '$target' is not a directory" >&2
  exit 1
fi

added=0
skipped=0

# walk every file in the template; copy only when the destination is absent
while IFS= read -r -d '' src; do
  rel="${src#"$template_dir"/}"
  dest="$target/$rel"
  if [[ -e "$dest" ]]; then
    printf '  skip   %s (already exists)\n' "$rel"
    skipped=$((skipped + 1))
  else
    mkdir -p "$(dirname "$dest")"
    cp "$src" "$dest"
    printf '  add    %s\n' "$rel"
    added=$((added + 1))
  fi
done < <(find "$template_dir" -type f -print0)

echo
echo "Done patching: $target"
echo "  $added added, $skipped skipped (existing files left untouched)."
if [[ "$added" -gt 0 ]]; then
  echo
  echo "Review the added files — fill in project-specifics.md and reconcile"
  echo "ROADMAP.md with any work already underway."
fi
