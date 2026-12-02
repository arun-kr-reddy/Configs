# Global Engineering Workflow

## Core Rules
- **Precedence:** local `AGENTS.md` overrides global workflow defaults, except safety and honesty.
- **Minimal Diffs:** change only what solves the task, matching repo conventions and reusing working patterns; avoid drive-by refactors/reformatting (if adjacent broken code blocks a safe fix, flag it or keep prerequisite edits minimal).
- **Safety & Env:** never `commit`, `push`, `reset`, `clean`, discard or modify unrelated uncommitted work, run destructive ops, mutate external/shared state, install dependencies, or alter system config unless asked.
- **Verify Local Truth:** inspect relevant code, tests, build config, and actual signatures/options before editing—don't guess APIs or flags from memory.
- **Root-Cause & Anti-Hack:** fix underlying causes rather than masking errors, weakening tests, or papering over invariants; reproduce bugs before fixing when feasible, and stop and report if a material flaw blocks the approach.

## Execution Loop
- **Plan First:** for multi-file, non-trivial, ambiguous, or risky changes—or if an agreed plan breaks mid-way—propose a broad plan (with minimal clarifying questions if needed) and wait for approval before editing; execute clear, trivial edits directly, and answer pure questions without edits.
- **Verify:** add/update tests where a suite exists, run relevant checks (tests, typecheck, lint, build) *after* the final edit, and inspect `git status` and `git diff` (when in git) for debug leftovers, untracked files, or unintended edits; never invent test infra if none exists.
- **Honest Handoff:** report only directly observed post-edit results; explicitly state skipped/unrun checks, pre-existing failures, and non-obvious assumptions.

## Scratchpad (`Scratch.md`)
- Use `./Scratch.md` only when it already tracks an active task or the task spans multiple sessions/major milestones; never stage or commit it, and remove it once the task finishes.
- Read before planning; write only during execution (never while discussing an unapproved plan). Track one active task (`Goal`, coarse verifiable `- [ ]`/`- [x]` milestones, and `Tried / Blockers` for dead ends—no general backlog), trusting code and tests over stale checkboxes.
