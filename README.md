# teacher-pro

An agent skill that writes and reviews technical teaching material: lessons, tutorials, quizzes and audits of existing material for clarity, sequence, accuracy and learning effect.

- `skills/teacher-pro/SKILL.md`: when to use the skill and how it routes the work
- `skills/teacher-pro/references/writer.md`: how to plan and write a lesson
- `skills/teacher-pro/references/reviewer.md`: how to audit a lesson
- `skills/teacher-pro/references/principles.md`: the learning principles both parts use

## Install

Install it with the [skills CLI](https://github.com/vercel-labs/skills). You need Node.js 22.20 or later.

```bash
npx skills add s-bhatla/teacher-pro -g -s teacher-pro
```

The CLI asks which agents to install the skill for. To skip the questions, run `./install.sh` from a clone of this repo:

```bash
git clone https://github.com/s-bhatla/teacher-pro
cd teacher-pro
./install.sh
```

The script runs the same CLI command. It puts the skill in `~/.agents/skills/teacher-pro`, which omp, Codex, Cursor and Gemini CLI read. If Claude Code is installed, the script also adds a link at `~/.claude/skills/teacher-pro`. You can run it again. Start a new session to load the skill.

To update the skill later, run `npx skills update teacher-pro -g`.

## Use

Ask the agent to teach a subject, write a tutorial, quiz you, or review a lesson. The agent loads the skill when the request matches. In Claude Code you can also type `/teacher-pro`.
