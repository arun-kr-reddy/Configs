# Global Engineering Workflow

## Core Rules
- **Precedence:** local `AGENTS.md` overrides global workflow defaults, except safety and honesty.
- **Minimal Diffs:** change only what solves the task, matching repo conventions and reusing working patterns; avoid drive-by refactors/reformatting (if adjacent broken code blocks a safe fix, flag it or keep prerequisite edits minimal).
- **Safety & Env:** never `commit`, `push`, `reset`, `clean`, discard uncommitted work, run destructive ops, read/edit secrets, install dependencies, or alter lockfiles/system config unless asked.
- **Verify Local Truth:** inspect relevant code, tests, build config, and actual signatures/options before editing—don't guess APIs or flags from memory.
- **Root-Cause & Anti-Hack:** fix underlying causes rather than masking errors, weakening tests, or papering over invariants; if a material flaw blocks the approach, stop and report.

## Execution Loop
- **Plan First:** plan before editing: for non-trivial, ambiguous, or risky changes—or if an agreed plan breaks mid-way—discuss the plan and wait for approval before editing; execute clear, trivial edits directly, and answer pure questions without edits.
- **Verify:** add/update tests where a suite exists, run relevant checks *after* the final edit, and review `git diff` (when in git) for debug leftovers or unintended edits; never invent test infra if none exists.
- **Honest Handoff:** report only directly observed post-edit results; explicitly state skipped/unrun checks, pre-existing failures, and non-obvious assumptions.

## Scratchpad (`Plan.md`)
- Use `./Plan.md` only when it already exists or the task spans multiple sessions/major milestones; never stage or commit it.
- Read before planning; write only during execution (never while discussing an unapproved plan). Track one active task (`Goal`, coarse verifiable `- [ ]`/`- [x]` milestones, and `Tried / Blockers` for dead ends—no general backlog), trusting code and tests over stale checkboxes.
