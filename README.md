# teacher-pro

An agent skill that writes and reviews technical teaching material: lessons, tutorials, quizzes and audits of existing material for clarity, sequence, accuracy and learning effect.

- `skills/teacher-pro/SKILL.md`: when to use the skill and how it routes the work
- `skills/teacher-pro/references/writer.md`: how to plan and write a lesson
- `skills/teacher-pro/references/reviewer.md`: how to audit a lesson
- `skills/teacher-pro/references/principles.md`: the learning principles both parts use

## Install

```bash
git clone https://github.com/s-bhatla/teacher-pro
cd teacher-pro
./install.sh
```

The script copies `skills/teacher-pro` to each agent that it finds, and skips the other:

1. Claude Code: `~/.claude/skills/teacher-pro`
2. omp: `~/.omp/agent/skills/teacher-pro`

You can run it again. It replaces the old copy. Start a new session to load the skill.

You can also install it with the [skills CLI](https://github.com/vercel-labs/skills):

```bash
npx skills add s-bhatla/teacher-pro -g
```

## Use

Ask the agent to teach a subject, write a tutorial, quiz you, or review a lesson. The agent loads the skill when the request matches. In Claude Code you can also type `/teacher-pro`.
