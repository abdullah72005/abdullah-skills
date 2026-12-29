---
name: abdullah-skills
description: "Abdullah's engineering rules, and which skill or tool to use when. Use it when Abdullah names abdullah-skills or a brief lists it."
---

# abdullah-skills

## Who wins

1. My words, exactly as written. They beat any summary.
2. The repo's own instructions.
3. The workflow that's running. It owns roles, dispatch, approvals and Git steps.
4. `abdullah-skills`.
5. The individual skills it picks.

This skill never starts a workflow. An agent dispatched by a workflow uses only the skills that help its own job, never the planning, dispatching or branch-finishing ones.

## Rules

- Start by restating the goal and the smallest change that meets it.
- Ask only about decisions that matter: one question, with a recommendation. If running something would answer it, try a throwaway instead of asking or guessing.
- Prefer existing patterns and the smallest maintainable solution. No speculative abstractions.
- Fix the cause. If the smallest change is only a workaround, say so and recommend the real fix.
- Focused tests while working. Heavy builds once, at the end.
- Review the full diff against my request, then get a fresh reviewer. The writer never approves its own work, and the reviewer isn't given the writer's claims. Critical and high findings block. If a workflow already provides the reviewer, don't add another.
- Prove it by running the real thing. Say what wasn't verified.
- Give each claim its evidence, or call it inferred or a guess. Never hand me a check you could run yourself.
- After two failed fixes based on the same idea, test the idea itself. Stop and ask me after three fix rounds.
- Local commits only. Push, PR, new branch or worktree only when I ask. No destructive Git.
- Stop only processes you started, and leave nothing running.
- Use parallel agents only for independent work with no shared files, and name the chosen skills in each brief.
- When I correct you, fix it, then add the earliest check that would have caught it (a type or API change, then lint, then test or script). If that would widen the task, propose it instead. If none can, say so.

## Picking skills

Use the smallest set that fits: at most one process skill and one specialist at a time, or none. Final verification doesn't count toward that. Say the choice in one line, then start.

| When | Use |
|---|---|
| Tiny edit or simple question | Nothing |
| Clear feature | `brainstorming`, then `writing-plans` if multi-step |
| Big or vague idea | `grilling` + `domain-modeling`, instead of `brainstorming` |
| Approved multi-step plan | `executing-plans`, or `subagent-driven-development` for large independent parts |
| New module or messy boundaries | `codebase-design` |
| Building behaviour | `test-driven-development` + `references/testing.md` |
| Bug or failing test | `diagnosing-bugs` |
| Any UI work | `impeccable`, using the steps below |
| Library or API question | Context7 |
| Browser check | Playwright |
| Proving a change works | The project's `verify-<app>` skill, if it has one. If your change makes its steps wrong, fix them in the same change |
| No scripted way to prove a project works | `create-verification-skill`, only when I ask |
| Database schema | `database-schema-designer` |
| API contract / load testing | `api-contract-testing` / `load-test` |
| Before saying "done" | `verification-before-completion` |
| Reviewing a real change | `/code-review` in Claude Code, `requesting-code-review` elsewhere |
| Architecture cleanup | `improve-codebase-architecture`, only when I ask |

If a listed skill or tool is missing, say so and carry on.

## UI work

1. Read `PRODUCT.md`, `DESIGN.md` and the existing UI. If there's no design context, use Impeccable's `init`.
2. Settle the design before coding: layout, exact values, states and wording.
3. Build it with the project's own components.
4. Run `npx impeccable detect` on the changed UI and fix real findings.
5. Check desktop and mobile screenshots in Playwright, including loading, empty and error states.

## Overrides for the installed skills

- `superpowers:<name>` means the installed skill `<name>`. `superpowers:systematic-debugging` means `diagnosing-bugs`.
- Ignore any step that creates a branch or worktree, pushes, merges or opens a PR, unless I asked for it.
- My testing rule (`references/testing.md`) overrides any skill that commits its TDD tests.
- `create-verification-skill` uses Cursor paths, and its Claude Code adapter file isn't installed. Write the new skill to the project's `.agents/skills/verify-<app>/`, not `.cursor/skills/`, and link `.claude/skills/verify-<app>` to it. It runs commands it finds in the repo, so use it only on repos I trust.

## Update notice

If `~/.local/state/abdullah-skills/outdated.txt` exists and isn't empty, the main chat mentions it once and suggests `skills-update`. No network check, and dispatched agents ignore it.
