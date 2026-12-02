#!/bin/sh
# Installs the teacher-pro skill with the skills CLI (https://github.com/vercel-labs/skills).
# You can run it again. Needs Node 22.20 or later.
set -eu

command -v npx >/dev/null || { echo "teacher-pro: install Node.js 22.20 or later first" >&2; exit 1; }

# codex is a "universal" agent: the CLI puts the skill in ~/.agents/skills,
# which omp, Codex, Cursor and Gemini CLI read. Claude Code gets a symlink to it.
agents=codex
if [ -d "$HOME/.claude" ] || command -v claude >/dev/null; then
  agents="$agents claude-code"
fi

# shellcheck disable=SC2086  # word-split the agent list on purpose
npx -y skills@1.7.2 add s-bhatla/teacher-pro -g -y -s teacher-pro -a $agents
echo "Done. Start a new agent session to load the skill."
