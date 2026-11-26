#!/bin/sh
# Installs the teacher-pro skill for Claude Code and omp. You can run it again.
set -eu
cd "$(dirname "$0")"
src=skills/teacher-pro
found=0

# Replace $1/teacher-pro with a fresh copy, so files removed from the repo go too.
put() {
  mkdir -p "$1"
  rm -rf "$1/teacher-pro"
  cp -R "$src" "$1/teacher-pro"
  echo "    installed: $1/teacher-pro"
  found=1
}

echo "1/2 Claude Code: ~/.claude/skills/teacher-pro"
if [ -d "$HOME/.claude" ] || command -v claude >/dev/null; then
  put "$HOME/.claude/skills"
else
  echo "    skipped: ~/.claude not found"
fi

echo "2/2 omp: ~/.omp/agent/skills/teacher-pro"
if [ -d "$HOME/.omp/agent" ] || command -v omp >/dev/null; then
  put "$HOME/.omp/agent/skills"
else
  echo "    skipped: ~/.omp/agent not found"
fi

[ "$found" = 1 ] || { echo "teacher-pro: install Claude Code or omp first" >&2; exit 1; }
echo "Done. Start a new Claude Code or omp session to load the skill."
