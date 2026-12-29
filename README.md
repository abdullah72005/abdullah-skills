# abdullah-skills

My engineering rules, and which skill or tool to use when.

## Use

Name it with your task:

| Tool | Type |
|---|---|
| Claude Code | `/abdullah-skills <task>` |
| Codex and T3 Code | `$abdullah-skills <task>` |
| OpenCode V2 | `@abdullah-skills <task>` |

This folder is the real copy, in `~/.agents/skills`. `~/.claude/skills/abdullah-skills` and `~/projects/abdullah-skills` link to it. Don't link it into `~/.codex/skills`: the orchestrator rejects links that leave its skills folder.

## Add a skill

1. Install it globally:
   `npx -y skills@latest add <owner/repo> -g -a claude-code codex opencode --skill <name>`
2. Add a row to the "Picking skills" table in `SKILL.md`, with the name in backticks.
3. Commit.

## Update

A check runs weekly when a shell opens, and writes `~/.local/state/abdullah-skills/outdated.txt`. Failures go to `check.log` next to it.

```bash
skills-update
```

It backs up, updates the skills and Impeccable, and lists any skill from the table that is missing. It never touches this folder.

## Waiting for Lauren Tan's three skills

`.github/workflows/watch-poteto.yml` looks every day for `design-principles`, `project-goals` and `empirical-research` in pstack and in her public repos. When one appears it opens an issue here, which GitHub emails me. Delete the workflow once they're installed. GitHub pauses scheduled workflows after 60 days without repo activity: re-enable it from the Actions tab.

## Undo

```bash
skills-update --undo
```

Restores the newest of the last five update backups, skill by skill, and keeps what it replaced in `~/.local/state/abdullah-skills/pre-undo/`. To go back further, extract an older archive from `update-backups/` over your home folder. The backup taken before the first setup is `~/.local/state/abdullah-skills/backup-2026-12-24/`.
