#!/usr/bin/env bash
# Link skills to where Claude Code and Codex look for them. Safe to re-run.
#
#   link-skills.sh                 global: this repo -> ~/.claude and ~/.agents
#   link-skills.sh <project-path>  project: .agents/skills -> .claude/skills
#
# Skills with an empty SKILL.md are skipped until they are written.
# Existing files and folders that are not symlinks are never replaced.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"

link() { # <source as written in the link> <destination>
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "skip (already exists, not a symlink): $2" >&2
    return
  fi
  ln -sfn "$1" "$2"
  echo "linked: $2 -> $1"
}

link_skills() { # <real skills dir> <link prefix> <target dir>
  local dir name
  mkdir -p "$3"
  for dir in "$1"/*/; do
    [ -d "$dir" ] || continue
    name="$(basename "$dir")"
    if [ ! -s "$dir/SKILL.md" ]; then
      echo "skip (SKILL.md empty or missing): $name"
      continue
    fi
    link "$2/$name" "$3/$name"
  done
}

if [ $# -gt 0 ]; then
  project="$(cd "$1" && pwd -P)"
  mkdir -p "$project/.agents/skills"
  # Relative links, so they still work when the project is cloned elsewhere.
  link_skills "$project/.agents/skills" "../../.agents/skills" "$project/.claude/skills"
else
  link_skills "$REPO/skills" "$REPO/skills" "$HOME/.claude/skills"
  link_skills "$REPO/skills" "$REPO/skills" "$HOME/.agents/skills"
  mkdir -p "$HOME/.claude" "$HOME/.codex"
  link "$REPO/global-instructions/AGENTS.md" "$HOME/.claude/CLAUDE.md"
  link "$REPO/global-instructions/AGENTS.md" "$HOME/.codex/AGENTS.md"
fi
