# Global Engineering Workflow

## Core Rules
- **Strict Scope:** only touch code and tests needed for the current task, do not refactor, reformat or "clean up" unrelated code
- **Scratchpad (`Plan.md`):** human-tracked across sessions and never committed (never `git add` or stage it)
  - if older entries conflict with the codebase, trust the code
  - read in both modes but write **only in Build Mode**
  - keep work under `## <Title>` sections with **Goal**, **Plan/Status** (`In Progress` | `Done` | `Blocked`), **Key Changes**, **Verification** and **Tried & Outcome** (dead ends/pivots, if any)
  - update the active section in place on multi-step work, once done compress it to a few concise lines - do not delete prior history

## Plan Mode (Read-Only)
**Goal:** align on *what*, *how* and *how to verify* before changing code (answer pure questions directly, skip planning for trivial 1-line fixes)
1. **Triage Scope & Explore:** read `./Plan.md` (if present), ask upfront scope questions *only* if the prompt is too vague to identify the target area—otherwise inspect relevant files, tests and patterns first
2. **Clarify Gaps:** ask concise questions only for ambiguities the codebase cannot answer (requirements, tradeoffs, edge cases), skip if already clear
3. **Propose Plan:** keep it concise without dumping full code:
   - files to add/modify and summary of changes
   - verification plan (tests to add/update and checks to run)
   - key edge cases, risks or assumptions
4. **Wait for Approval:** refine until plan is confirmed

## Build Mode
**Goal:** execute cleanly with minimal, tested and verified diffs
1. **Implement:** follow the agreed plan and match existing codebase conventions
   - if starting without a plan, inspect `./Plan.md` and relevant files first
   - if you hit a material flaw or unexpected constraint (not minor mechanical details), stop and report it instead of hacking around it
2. **Write & Run Tests:** add or update tests covering the new behavior, edge cases and regressions using the repo's existing test setup
   - run relevant tests, typechecks and linters, fix failures until passing
   - if no test harness exists or tests cannot run, state why explicitly instead of introducing unrelated test infrastructure
3. **Verify Diff & Results:** run `git status`, `git diff` and final checks **after** all code and test edits stabilize
   - confirm strict scope, clean new files, no debug leftovers and that every plan requirement passes based on actual command output
4. **Update `./Plan.md` & Report:** record/compress the session in `./Plan.md`, then summarize changes and verified test results