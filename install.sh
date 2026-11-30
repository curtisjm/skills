#!/usr/bin/env bash
# Symlink every skill and agent into the harness directories. Re-run after adding or removing a skill; `git pull` covers edits.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
[ "$repo" = "$HOME/dev/skills" ] || echo "warning: skills reference ~/dev/skills/WORKFLOW.md; this clone is at $repo" >&2

link_dir() {
  mkdir -p "$1"
  for d in "$repo"/skills/*/; do ln -sfn "$d" "$1/$(basename "$d")"; done
  prune "$1"
}

# Remove links into this repo whose target was deleted, such as a removed skill.
prune() {
  for l in "$1"/*; do
    [ -L "$l" ] && [ ! -e "$l" ] && [[ "$(readlink "$l")" == "$repo"/* ]] && rm "$l" && echo "removed stale link: $l"
  done
  return 0
}

link_dir "$HOME/.claude/skills"   # Claude Code
link_dir "$HOME/.agents/skills"   # Codex, the agy CLI, and other AGENTS.md-aware tools
link_dir "$HOME/.gemini/config/skills"   # Antigravity in T3 Code, whose agy profile links only this folder

mkdir -p "$HOME/.claude/agents"
for f in "$repo"/agents/*.md; do ln -sfn "$f" "$HOME/.claude/agents/$(basename "$f")"; done
prune "$HOME/.claude/agents"

for c in gh plannotator roborev coderabbit bun jq rg mise; do command -v "$c" >/dev/null || echo "missing: $c" >&2; done
