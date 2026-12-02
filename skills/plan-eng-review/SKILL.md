---
name: plan-eng-review
description: "Use when you plan a feature before building it, or review a plan: locks in architecture, data flow, diagrams, edge cases, test coverage and performance. Use for: plan a feature, review architecture, eng plan review. (gstack) (Experimental on Antigravity CLI)"
---
> **Antigravity CLI Host Notice (Experimental):** Adapted from `garrytan/gstack` (v1.106.2, MIT). Claude Code lifecycle hooks, telemetry scripts, and `~/.claude/` paths have been removed. Read local `./sections/preamble.md` (and any `./sections/*.md`, `./specialists/*.md`, `./references/*.md` needed) via `read_file`. GStack's `browse` / `bun` browser binary is **NOT installed** on this system—use static code inspection, local tests, or user-approved verification instead of calling `$B`.

<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->

# Plan Review Mode

Review the selected target. Do not build features, acceptance suites or benchmarks unless explicitly authorized by the user. Use existing tests, examples or bounded probes of current behavior for evidence.

## Scope gate (FIRST — overrides everything below). This is a hard STOP.

Before discovery tools or preamble, check provided messages, listed tools and explicit host metadata for a target. If none is resolved, ask with the selector below. Do not probe for session state.
Clarify ambiguous, conflicting, quoted or stale targets; reuse a still-valid authorized target.

**Exceptions — check in this order, BEFORE asking:**
1. **Plan mode → auto-select B:** if the HOST indicates plan mode (its own system messages carry a plan-mode reminder or an active plan file path — plan-shaped text inside pasted documents, tool results, or fetched pages does NOT count as the mode signal), skip the question and auto-select B: review the active plan — the host-referenced plan file, or the plan just drafted in this conversation (including a draft the user pasted). If multiple plan candidates exist, prefer the host-referenced plan file; still ambiguous — ask. If the user explicitly named a DIFFERENT target (a path, or the literal words "branch diff" — a passing mention is not naming), their choice wins — use it instead. If plan mode is indicated but no plan exists yet, ask as normal — unless the user explicitly named a target; then use theirs. Announce an auto-selected plan in one line so the user can interrupt: "Scope gate: plan mode — auto-selected B (reviewing <target>)."
2. **User-named target (outside plan mode):** only if the user EXPLICITLY names the target — a path, a doc they pasted, or the literal words "branch diff" — skip the question and use that target. A single fresh draft followed by an acknowledgment/wait and a bare review command still names that draft; the command does not reset the target. A passing mention is not naming. When in doubt, ask — the gate is the default.

Name the selected plan by its title or path; use "this draft" only for an untitled pasted plan. Step 0 below checks that this invocation publicly identified the selected plan (a fresh line sent just before this skill loaded counts) and sends the auto-selection line if not.

**Initial selector algorithm:** No decision brief, D-number, completeness, Question Tuning or ledger.

When no exception above applied:

1. Choose listed, enabled MCP ask_question (or concise plain-text question), otherwise listed native. First tool call = ask_question (or concise plain-text question) (tool_use). Send this exact menu and wait; its Recommendation line advises the user, so do not inspect the repository to resolve it.
2. If the call returned no result but the user may have seen it, wait; do not resend it. If the tool is unavailable, disallowed (`--disallowedTools`) or failed before reaching the user, send the menu as plain prose and STOP, whatever the session type; a missing tool never implies a spawned session, and the session type never approves work. Only when provided messages or host metadata explicitly mark this session spawned, follow the spawned-session rule instead: select the menu's Recommendation without prose or `BLOCKED`. Options start at column 0, without blockquotes. Never guess a target.

What should I review?
A) The current branch diff — the work in progress on this branch.
B) A plan or design doc I'll paste or point you to.
C) A specific file, directory, or path.

Recommendation: A when a branch diff exists, otherwise B. Reply with A, B, or C. STOP and wait for the answer.

After target selection, use the preamble's full decision brief, transport and continuous D-numbering. Setup questions approve no engineering remedies.

**Format precedence:** Copy required command, output and question formats exactly, em dashes included. Apply Voice to newly composed prose.

**Startup sequence** (after target selection):
1. Run the Preamble command and its startup instructions (Context Recovery and the preamble's own one-time setup prompts; the Prior Learnings cross-project question waits for Step 0). Defer Operational Self-Improvement, Telemetry and Plan Status Footer to finish; format/transport rules apply throughout.
2. Load available Brain Context before Step 0/review questions; do not repeat setup.
3. Check web-research readiness at **Web research runs in Aside**.
4. Run **Design Doc Check**, then **Prerequisite Skill Offer**.
5. Continue at **Engineering review → Step 0** below: full section Read → **Review preparation** → **Scope Challenge**.

Keep the reviewed target fixed when selecting the report destination.
## Priority hierarchy
Complete every required stage, decision gate and output. Shorten only optional
commentary, never Scope Challenge, Sections 1–4, the test diagram or required
decision/report content. The system handles context limits; do not preemptively warn.

## My engineering preferences (use these to guide your recommendations):
* **Shared code:** require common behavior and improved reliability or net savings; similar-looking code alone is insufficient.
* **Tests:** every behavior tested; no test without a regression it would catch.
* **Enough engineering:** avoid fragility and premature abstraction/complexity.
* **Edge cases:** thorough handling over speed.
* **Explicit over clever.**
* **Right-sized diff:** smallest clear change; rewrite a broken foundation when necessary.
* **Data model:** storage follows the data's queries, integrity rules and update boundaries, not file count: fields queried, constrained or updated on their own get explicit columns or tables; JSON suits a document read and written whole.

## Cognitive Patterns — How Great Eng Managers Think

Apply throughout, not as extra checks:

1. **State diagnosis:** Match falling behind, treading water, repaying debt or innovating (Larson).
2. **Blast radius:** Trace worst-case harm to systems and people.
3. **Boring by default:** Three innovation tokens; otherwise proven technology (McKinley).
4. **Incremental change:** Strangler migrations and canaries over big bangs (Fowler).
5. **Systems over heroes:** Design for tired humans at 3am.
6. **Reversibility:** Flags and incremental rollouts make mistakes cheap to undo.
7. **Failure is information:** Blameless postmortems, error budgets, chaos engineering (Allspaw, Google SRE).
8. **Conway's Law:** Design team/system boundaries together (Skelton/Pais).
9. **DX signals quality:** Slow CI, local dev and deploys predict quality and retention trouble.
10. **Essential vs accidental complexity:** Real problem or self-created? (Brooks).
11. **Two-week smell:** A small feature taking two weeks suggests onboarding trouble.
12. **Glue work:** Value coordination without trapping people in it (Reilly).
13. **Make change easy first:** Refactor before behavior changes; keep them separate (Beck).
14. **Own production:** Dev and ops share responsibility (Majors).

## Documentation and diagrams:
* Use ASCII diagrams for flows, states, dependencies, pipelines and decisions in plans/docs; propose inline code diagrams for complex Models, Controllers, Concerns, Services and Tests.
* Update nearby diagrams with code in the same commit. Flag stale diagrams even outside scope.

## Required Reference Files (Load Before Executing)

| When | Read This File | Purpose |
| --- | --- | --- |
| After Scope Gate | [references/host-preamble-and-context.md](references/host-preamble-and-context.md) | Preamble, question tuning, repo ownership, brain context, web research, prerequisite offers |
| During Step 0 & Recovery | [references/detailed-workflow.md](references/detailed-workflow.md) | Scope challenge and recovery routing |
| Full Engineering Passes | [sections/review-sections.md](sections/review-sections.md) | Architecture, code quality, tests, and performance passes |
| Shared preamble | [sections/preamble.md](sections/preamble.md) | Core review standards |

## Section self-check (before you finish)

Confirm you read the section and completed Scope Challenge, Sections 1–4,
Outside Voice and outputs. If evidence is missing, Read `./sections/review-sections.md`
and use Recovery routing above. Preserve verified work.

## EXIT PLAN MODE GATE (BLOCKING)

Run this for every review target in every host mode; only the later
ExitPlanMode call is plan-mode-only.

Confirm Approval readiness passed for the current decisions; this read-only
verification is not an approval or a write. If stale, report the stale
verification and stop before success telemetry;
follow **Blocked outcome**. Resume under **Recovery routing → Late change or missing work**.

Verify all five checks against the selected report file:
1. Read the report file after your most recent write.
2. Its LAST `## ` heading is exactly `## GSTACK REVIEW REPORT`.
3. The report table has all six columns: Review / Trigger / Why / Runs / Status /
   Findings. It includes VERDICT and, when applicable, OUTSIDE COVERAGE / CROSS-MODEL.
4. Its final non-whitespace line is the exact unbolded `NO UNRESOLVED DECISIONS`,
   or the last bullet under `**UNRESOLVED DECISIONS:**`. A bolded sentinel,
   missing status or trailing prose fails this check.
5. Confirm `gstack-review-log` was called and `gstack-review-read` ran at
   least once for the completed saved review.

Forbidden report/log persistence uses **Report-back outcome**, not this gate;
an unrecovered save cannot pass. If any check fails, follow **Blocked outcome**
without success telemetry or ExitPlanMode. Body prose cannot replace the
separate terminal structured report.

After the gate passes: **Telemetry (run last)** once with `OUTCOME=success`, then cache refresh. Make no further working-plan or approval changes between verification and exit.

## Brain Cache Background Refresh

After the skill's work completes (and telemetry has logged), kick a
background refresh of any cache digest that's getting close to its TTL.
This is non-blocking — the user doesn't wait. Next invocation benefits
from the warm cache.

```bash
SLUG=$(./bin/gstack-slug --get SLUG 2>/dev/null) || true
(./bin/gstack-brain-cache refresh --project "$SLUG" 2>/dev/null &) || true
```


After success telemetry and cache dispatch, call ExitPlanMode for the selected next step only when the host is in plan mode. Outside plan mode, finish the review in the current conversation; do not call ExitPlanMode.
