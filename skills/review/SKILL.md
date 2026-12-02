---
name: review
description: "Use when you review a diff before it lands: local changes, a branch or a PR. Use for: review my changes, look over my diff, review this pr. (gstack) (Experimental on Antigravity CLI)"
---
> **Antigravity CLI Host Notice (Experimental):** Adapted from `garrytan/gstack` (v1.106.2, MIT). Claude Code lifecycle hooks, telemetry scripts, and `~/.claude/` paths have been removed. Read local `./sections/preamble.md` (and any `./sections/*.md`, `./specialists/*.md`, `./references/*.md` needed) via `read_file`. GStack's `browse` / `bun` browser binary is **NOT installed** on this system—use static code inspection, local tests, or user-approved verification instead of calling `$B`.

<!-- AUTO-GENERATED from SKILL.md.tmpl — do not edit directly -->
<!-- Regenerate: bun run gen:skill-docs -->

## Done means

Finish only when each of these exists (contract v1):

- `specialists-dispatched`: the specialist selection printed (`Dispatching N specialists:` ...), then one Agent dispatch per specialist it names (none when a small diff skips them), plus `red-team` when Bash prints `DIFF_LINES: N` over 200.
- `adversarial-pass`: an Agent dispatch for the adversarial pass, its prompt including "Think like an attacker and a chaos engineer".
- `outside-voice`: Step 4.8's `gstack-outside-voice --pass adversarial` status, or a non-ready `CODEX_MODE:`.
- `review-report`: a `Pre-Landing Review` with Gate edits filled in (`none: <why>` where the skill's own stop rule leaves one empty).

`./bin/gstack-skill-contract check` reads them from the transcript (docs/skill-routing-and-contracts.md). For an item that truly does not apply, run `./bin/gstack-skill-contract waive <item> --reason "<why>"` (this session only; it counts as a miss).
# Pre-Landing PR Review

Review the branch diff against the base for structural issues tests miss.

---

## Section index — Read each section when its situation applies

This skill is a decision-tree skeleton. The steps below point to on-demand
sections. Read a section in full before doing its step; do not work from memory.

| When | Read this section |
|------|-------------------|
| leaving Step 1.5 | `sections/plan-completion.md` |
| Select surfaces and read QA methods | Inline in [Step 4](#step-4-critical-pass-core-review); setup and probes run in Step 4.7 |
| dispatching the Review Army specialists and merging their findings after the critical pass (Step 4.5) | `sections/review-army.md` |
| running Step 4.8's reviews | `sections/adversarial.md` |
| reusing explicitly skipped shared-code advice (Step 5.0) | `sections/shared-code-reuse.md` |

---

## Required Reference Files (Load Before Executing)

| When | Read This File | Purpose |
| --- | --- | --- |
| Before Step 1 | [references/host-preamble-and-context.md](references/host-preamble-and-context.md) | Preamble, question tuning, repo ownership, base branch detection |
| During Steps 1–5.8 | [references/detailed-workflow.md](references/detailed-workflow.md) | Branch/scope drift, diff scans, critical pass, confidence calibration, Fix-First flow, learnings |
| Step 2 Checklist (Mandatory) | [checklist.md](checklist.md) | Core pre-landing bug & security checklist |
| Plan completion / Adversarial / Army | [sections/plan-completion.md](sections/plan-completion.md), [sections/review-army.md](sections/review-army.md), [sections/adversarial.md](sections/adversarial.md) | Specialist & adversarial review passes |

## Important Rules

- **Read the FULL diff before commenting.** Do not flag issues already addressed in the diff.
- **Fix-first, not read-only.** AUTO-FIX items are applied directly, ASK items only after user approval. Never commit, push, or create PRs — that's /gstack-ship's job.
- **Be terse.** One line problem, one line fix. No preamble.
- **Only flag real problems.** Skip anything that's fine.
- **Optional extractions stay advisory.** Shared-code opportunities need verified callers and useful reliability or total savings; similarity alone is not a defect. Keep actual defects independently actionable.
- **Use the reply templates from greptile-triage.md.** Every reply includes evidence. Never post vague replies.
