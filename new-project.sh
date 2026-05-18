#!/usr/bin/env bash
#
# wizzielyn — new-project wizard
#
# Scaffolds a new project that follows the spec-driven, test-first,
# multi-agent SDLC methodology. Copies the generic methodology document set
# into a fresh project folder. Does NOT touch git or GitHub — that is left to
# you (or the agent picking the project up).
#
# Usage:  ./new-project.sh
#
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
template_dir="$script_dir/template"

if [[ ! -d "$template_dir" ]]; then
  echo "error: template directory not found at $template_dir" >&2
  exit 1
fi

default_location="$HOME/projects"

# --- prompts -----------------------------------------------------------------
read -r -p "Project location [$default_location]: " location
location="${location:-$default_location}"
location="${location/#\~/$HOME}"

read -r -p "Project name: " name
name="$(printf '%s' "$name" | tr -d '[:space:]')"
if [[ -z "$name" ]]; then
  echo "error: project name is required" >&2
  exit 1
fi

target="$location/$name"
if [[ -e "$target" ]]; then
  echo "error: $target already exists — refusing to touch it" >&2
  exit 1
fi

# --- scaffold ----------------------------------------------------------------
mkdir -p "$target"
cp -R "$template_dir/." "$target/"

# pre-fill the project name in project-specifics.md (portable in-place sed)
specifics="$target/project-specifics.md"
if [[ -f "$specifics" ]]; then
  sed -i.bak "s|^- \*\*Project name:\*\*.*|- **Project name:** $name|" "$specifics"
  rm -f "$specifics.bak"
fi

echo
echo "Created project '$name' at: $target"
echo
echo "Next steps:"
echo "  1. Fill in $target/project-specifics.md (owner, repo, language, toolchain)."
echo "  2. Read $target/CLAUDE.md — the engineering constitution."
echo "  3. Start the requirement loop: discuss R-0001, then write it from"
echo "     requirements/TEMPLATE.md."
echo
echo "Git and GitHub are intentionally left to you."
