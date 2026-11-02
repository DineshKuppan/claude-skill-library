# Claude Skill Library

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![Skills](https://img.shields.io/badge/skills-13-green)
![Claude Code](https://img.shields.io/badge/built%20for-Claude%20Code-orange)

A curated set of **13 ready-to-use [Claude Code](https://docs.claude.com/en/docs/claude-code) skills** for learning, building AI agents, planning software, research, and business work. Each skill is a slash command, such as `/feynman-technique` or `/app-blueprint`, that runs a structured, interactive workflow with built-in guardrails.

## Contents
- [Quick start](#quick-start)
- [Skills](#skills)
- [Installation options](#installation-options)
- [How skills work](#how-skills-work)
- [Design principles](#design-principles)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [Credits & license](#credits--license)

## Quick start
```bash
git clone https://github.com/DineshKuppan/claude-skill-library.git
cd claude-skill-library
./install.sh
```
Start a new Claude Code session, then try:
```text
/feynman-technique recursion ./notes/recursion.pdf
/app-blueprint a habit tracker that reminds me over WhatsApp
/research-analyst Is SQLite a good choice for a multi-tenant SaaS in 2026?
/client-doc-reviewer ./proposals/acme-quote.md
```

**Requirements:** [Claude Code](https://docs.claude.com/en/docs/claude-code) on macOS or Linux, which `install.sh` needs for bash and symlinks. On Windows, see the [copy-based install](#option-c-copy-a-single-skill).

---

## Skills

**Mode:** *auto* skills can also start on their own when your request matches their description. *manual* skills run only when you type the command, because they are long, multi-phase, or create files.

### 01 · Learning Techniques
Study coaches that make you recall the material actively instead of rereading it. Pass a topic and, optionally, paths to your study materials.

| Command | What it does | Mode |
|---|---|---|
| [`/feynman-technique`](01-learning-techniques/feynman-technique/SKILL.md) `[topic] [materials]` | Explain it simply → find gaps → relearn → simplify | auto |
| [`/cornell-notes`](01-learning-techniques/cornell-notes/SKILL.md) `[topic] [materials]` | Cue / notes / summary notes, cue-based recall, and a summary you write yourself | auto |
| [`/interleaving-practice`](01-learning-techniques/interleaving-practice/SKILL.md) `[topic]` | Mixed practice so you learn to tell similar methods apart | auto |
| [`/spaced-repetition`](01-learning-techniques/spaced-repetition/SKILL.md) `[topic] [materials]` | Flashcards and an adaptive review schedule (starts at Day 1/3/7/14/30), with progress saved between sessions | auto |

> **Suggested order:** Feynman (understand) → Cornell (capture) → Interleaving (apply) → Spaced Repetition (retain).

### 02 · AI Agent Building
| Command | Scope | Mode |
|---|---|---|
| [`/agent-builder`](02-ai-agent-building/agent-builder/SKILL.md) `[job]` | Build, test, and ship **one** agent for one recurring job (any runtime, including Grok Bot) | manual |
| [`/multi-agent-team-designer`](02-ai-agent-building/multi-agent-team-designer/SKILL.md) `[workflow]` | **Design** a 3–5 agent team: blueprints, prompts, handoffs, 7-day plan | auto |
| [`/autonomous-agent-team`](02-ai-agent-building/autonomous-agent-team/SKILL.md) `[project]` | A 5-role pipeline (research → plan → build → test → review) with memory files and status briefs | manual |

> **Which one?** For one recurring task, use `agent-builder`. For a business process, use `multi-agent-team-designer`. For a whole project built end to end, use `autonomous-agent-team`.

### 03 · Software & Workflow Planning
| Command | Input → Output | Mode |
|---|---|---|
| [`/ai-workflow-architect`](03-software-and-workflow-planning/ai-workflow-architect/SKILL.md) `[goal]` | Any goal → a step-by-step AI workflow with quality checks | auto |
| [`/app-blueprint`](03-software-and-workflow-planning/app-blueprint/SKILL.md) `[idea]` | App idea → full dev blueprint: stack, architecture, DB/API, roadmap, tests, deploy | auto |
| [`/reverse-engineer-app`](03-software-and-workflow-planning/reverse-engineer-app/SKILL.md) `[target]` | An app you own or may inspect → evidence ledger → original blueprint → your own rebuild | manual |

### 04 · Research, Business & Review
| Command | Use when | Mode |
|---|---|---|
| [`/research-analyst`](04-research-business-and-review/research-analyst/SKILL.md) `[question]` | You need a sourced, cross-checked research report | auto |
| [`/business-growth-strategist`](04-research-business-and-review/business-growth-strategist/SKILL.md) `[business]` | You're a solo founder or creator building an AI-powered growth system | manual |
| [`/client-doc-reviewer`](04-research-business-and-review/client-doc-reviewer/SKILL.md) `[file]` | You want a last check on a client document: every flag quotes the doc and is ranked by cost | auto |

---

## Installation options

### Option A: all skills, every project (recommended)
```bash
./install.sh            # symlink every skill into ~/.claude/skills
./install.sh --remove   # remove those symlinks
```
- Skills are **symlinked**, so `git pull` updates them in place. Run `./install.sh` again only when new skills are added.
- If a skill with the same name already exists in `~/.claude/skills` as a real folder, the script skips it and never overwrites it.

### Option B: one project only
Copy the skills you want into the project's `.claude/skills/` folder and commit them, so your team gets them too:
```bash
mkdir -p /path/to/project/.claude/skills
cp -R 03-software-and-workflow-planning/app-blueprint /path/to/project/.claude/skills/
```

### Option C: copy a single skill
Copy any `<skill>/` folder (the one containing `SKILL.md`) into `~/.claude/skills/`. This also works on Windows (`%USERPROFILE%\.claude\skills\`).

### Updating
```bash
git pull   # symlinked installs pick up changes automatically
```

## How skills work
Each skill is a folder with one `SKILL.md` file:

```markdown
---
name: feynman-technique                 # becomes the /feynman-technique command
description: What it does and when to use it   # Claude reads this to decide when to auto-invoke
argument-hint: "[topic] [materials]"    # shown in the command menu
disable-model-invocation: true          # optional: manual-only (/command), never auto-triggered
---
Instructions for Claude… $ARGUMENTS is replaced by whatever you type after the command.
```

## Design principles
Every skill follows the same pattern, which is worth copying when you write your own:

**role → clarify (one question at a time) → workflow / phases → rules & guardrails → output format → final check**

- **Interactive:** asks only the questions that change the result, one at a time, and states its assumptions for the rest.
- **Grounded:** reads the files and URLs you give it as the primary source, and uses web search for research. It never invents data, sources, prices, or statistics.
- **Safe by default:** asks for approval before anything irreversible or external (posting, sending, deleting, buying, deploying), and keeps secrets in environment variables.
- **Honest about status:** never claims something was tested or scheduled unless it was. Agent skills end with a *WHAT COULD BREAK* section and a status line: WORKING, PARTIALLY WORKING, or NOT YET RUNNING.
- **Persistent where useful:** offers to save outputs (blueprints, notes, review schedules) as markdown files, so later sessions can continue.

## Troubleshooting
| Problem | Fix |
|---|---|
| Command doesn't appear | Start a **new** Claude Code session after installing, then type `/` to browse the commands. |
| `SKIP … a non-symlink already exists` | You already have a skill with that name. Rename or remove yours, or keep it. |
| Skill starts when you didn't ask for it | Add `disable-model-invocation: true` to its frontmatter to make it manual-only. |
| Broken links after moving the repo | Run `./install.sh` again from the new location. |

## Contributing
Contributions are welcome.
1. Pick a category folder, or propose a new `05-…` category.
2. Create `<category>/<skill-name>/SKILL.md`. The folder name must match `name:` (lowercase, hyphens).
3. Write a specific `description` that says **what it does** and **when to use it**, because that's what Claude uses to decide when to start it.
4. Follow the [design principles](#design-principles) and add the skill to the table above.
5. Run `./install.sh`, try the skill in Claude Code, then open a pull request.

## Responsible use
- `/reverse-engineer-app` is only for software you own, open-source projects, or targets you have permission to inspect. It never bypasses DRM, logins, paywalls, or licenses, and it never copies code or branding.
- `/business-growth-strategist` and `/research-analyst` give guidance, not guarantees. Check important facts and decisions yourself.

## Credits & license
These skills are adapted from prompts shared in public social media posts, then rewritten and extended for Claude Code. Credit for the original ideas goes to their authors; if you recognize your work, open an issue and I'll gladly add attribution. The adaptations in this repo are released under the [MIT License](LICENSE).
