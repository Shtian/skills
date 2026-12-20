#!/usr/bin/env bash
set -euo pipefail

repo_skills="$(cd "$(dirname "$0")/skills" && pwd)"
agents_dir="$HOME/.agents/skills"
claude_dir="$HOME/.claude/skills"
mkdir -p "$agents_dir" "$claude_dir"

link() {
  local target="$1" path="$2"
  if [ -L "$path" ]; then
    ln -sfn "$target" "$path"
  elif [ -e "$path" ]; then
    echo "skip $path: a real file or folder is there, move it first" >&2
    return
  else
    ln -s "$target" "$path"
  fi
  echo "linked $path"
}

for skill in "$repo_skills"/*/; do
  name="$(basename "$skill")"
  link "$repo_skills/$name" "$agents_dir/$name"
  link "../../.agents/skills/$name" "$claude_dir/$name"
done
