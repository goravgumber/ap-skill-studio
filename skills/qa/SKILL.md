---
name: qa
description: "Use when you test the site, API or CLI and fix bugs. Use for: qa test this, find bugs on site, test the site. (gstack) (Experimental on Antigravity CLI)"
---
> **Antigravity CLI Host Notice (Experimental):** Adapted from `garrytan/gstack` (v1.106.2, MIT). Claude Code lifecycle hooks, telemetry scripts, and `~/.claude/` paths have been removed. Read local `./sections/preamble.md` (and any `./sections/*.md`, `./specialists/*.md`, `./references/*.md` needed) via `read_file`. GStack's `browse` / `bun` browser binary is **NOT installed** on this system—use static code inspection, local tests, or user-approved verification instead of calling `$B`.

# /qa: Test → Fix → Verify

---

## Section index — Read each section when its situation applies

Read sections in full when directed; do not work from memory.

| When | Read this section |
|------|-------------------|
| setting up or probing a target, unless this invocation already established its surfaces and isolation | `sections/scope.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| setting up an explicitly selected browser surface; never for functional-only targets | `sections/browser-setup.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| running the selected target's QA baseline and exploratory probes, with caller-owned authority | `sections/exploratory.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| probing a selected API, CLI, job, worker or webhook surface with repository-supported tools | `sections/system-functional.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| rechecking a reproduced browser defect after repair; never for a functional-only repair | `sections/browser-verify.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| checking the browser target's test framework during Setup; never for functional-only targets — ecosystem detection, authorized bootstrap, CI pipeline and first tests | `sections/test-bootstrap.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| running the QA baseline (Phases 1-6) — mode selection (Diff-aware/Full/Quick/Regression), the phase-by-phase browser workflow, the Health Score Rubric, framework-specific guidance, and the browser-testing Important Rules | `sections/qa-patterns.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |
| running a worst-case data pass (/qa worst-case or /qa-only worst-case) | `sections/worst-case.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory |

---

## Required Reference Files

- [references/host-preamble-and-context.md](references/host-preamble-and-context.md) — Host preamble, question tuning, repo ownership, base branch detection.
- [references/detailed-workflow.md](references/detailed-workflow.md) — Phase 7–11 triage, regression-test-before-fix loop, final verification, and report templates.

## Setup

> **STOP.** Before setting up or probing a target, unless this invocation already established its surfaces and isolation, Read `sections/scope.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory in full and follow it.
> Use this host's installed path, never the product working directory or another host's assets.
> If missing or unreadable, report a QA setup blocker and its affected probes as blocked; continue other safe probes (independent functional/static checks). Missing/unreadable assets block required QA.

**Parse the user's request for these parameters:**

| Parameter | Default | Override example |
|-----------|---------|-----------------:|
| Target | (infer from request/repository or ask) | Browser URL, API route, CLI command, job, worker or webhook |
| Tier | Standard | `--quick`, `--exhaustive` |
| Mode | full | `--quick`, `--regression <previous-report-or-baseline>` |
| Output dir | `.gstack/qa-reports/` | `Output to /tmp/qa` |
| Scope | Selected target (or diff-scoped) | `Focus on duplicate webhook delivery` |
| Worst-case | off | `worst-case the member row`: hardest plausible data in one component |
| Auth | Isolated synthetic identity for functional probes | Browser session handling lives in browser setup; never request credentials in chat |

**Tiers determine which issues get fixed:**
- **Quick:** Fix critical + high severity only
- **Standard:** + medium severity (default)
- **Exhaustive:** + low/cosmetic severity

`--quick` sets both the Quick fix tier and Quick exploration; `--exhaustive` changes only the fix tier.
Regression mode preserves the selected fix tier.
If both `--quick` and `--regression` are supplied, ask which exploration mode to use
before setup or probes. Keep the selected fix tier; this choice concerns exploration only.

**On a feature branch without an explicit scope:** Use diff-aware testing of changed
and adjacent behavior. Select the surface first; absence of a URL never forces a browser.

**Check for clean working tree:**

```bash
git status --porcelain
```

If dirty, **STOP** and use ask_question (or concise plain-text question). Explain that a clean tree keeps QA fixes atomic:
- A) Commit all current changes with a descriptive message before QA (recommended).
- B) Stash changes, run QA, then pop the stash.
- C) Abort for manual cleanup.

Execute only the user's choice before continuing setup.

**Prepare report artifacts before browser setup.** Resolve any supplied prior report
and baseline paths before writing. Select the output override or `.gstack/qa-reports`.
Create that directory if absent. Use the directory as `REPORT_DIR`
only when it is empty; otherwise choose a fresh owned run subdirectory.
Use `run-YYYYMMDDTHHMMSSZ` in UTC, adding a suffix on collision. Keep all local evidence there.
Never overwrite previous reports, baselines, screenshots or exploration notes.
A caller's fixed artifact paths and permissions take precedence; if preserving them
safely is impossible, report the output blocker rather than expanding write authority.

**Browser surface only:** load its setup; functional-only runs skip this section.

> **STOP.** Before setting up an explicitly selected browser surface; never for functional-only targets, Read `sections/browser-setup.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory in full and follow it.
> Use this host's installed path, never the product working directory or another host's assets.
> If missing or unreadable, report a QA setup blocker and its affected probes as blocked; continue other safe probes (independent functional/static checks). Missing/unreadable assets block required QA.

**Browser surface only:** check the test framework and use the existing bootstrap
offer if needed. Functional targets use supported native tests or report the gap;
they do not load this browser bootstrap or generate CI.

> **STOP.** Before checking the browser target's test framework during Setup; never for functional-only targets — ecosystem detection, authorized bootstrap, CI pipeline and first tests, Read `sections/test-bootstrap.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory in full and follow it.
> Use this host's installed path, never the product working directory or another host's assets.
> If missing or unreadable, report a QA setup blocker and its affected probes as blocked; continue other safe probes (independent functional/static checks). Missing/unreadable assets block required QA.

---

## Prior Learnings

Search for relevant learnings from previous sessions:

```bash
_CROSS_PROJ=$(./bin/gstack-config get cross_project_learnings 2>/dev/null || echo "unset")
echo "CROSS_PROJECT: $_CROSS_PROJ"
if [ "$_CROSS_PROJ" = "true" ]; then
  { _LE=$(./bin/gstack-learnings-search --limit 10 --query "qa testing bug regression flake fixture" --cross-project 2>&1 >&3 3>&-); _LR=$?; } 3>&1
else
  { _LE=$(./bin/gstack-learnings-search --limit 10 --query "qa testing bug regression flake fixture" 2>&1 >&3 3>&-); _LR=$?; } 3>&1
fi
[ "$_LR" = 0 ] || { _LE=${_LE%%$'\n'*}; echo "LEARNINGS: unavailable (${_LE:-exit $_LR})"; }
```

If `CROSS_PROJECT` is `unset` (first time): Use ask_question (or concise plain-text question):

> gstack can search learnings from your other projects on this machine to find
> patterns that might apply here. This stays local (no data leaves your machine).
> Recommended for solo developers. Skip if you work on multiple client codebases
> where cross-contamination would be a concern.

Options:
- A) Enable cross-project learnings (recommended)
- B) Keep learnings project-scoped only

If A: run `./bin/gstack-config set cross_project_learnings true`
If B: run `./bin/gstack-config set cross_project_learnings false`

Then re-run the search with the appropriate flag.

If learnings are found, incorporate them into your analysis. When a QA finding
matches a past learning, display:

**"Prior learning applied: [key] (confidence N/10, from [date])"**

This makes the compounding visible. The user should see that gstack is getting
smarter on their codebase over time.

## Test Plan Context

Prefer the richer of recent project test plans and plans in conversation over git diff:

1. **Project-scoped test plans:** Find the latest for this repo:
   ```bash
   GSTACK_STATE_ROOT=$(./bin/gstack-paths --get GSTACK_STATE_ROOT); : "${GSTACK_STATE_ROOT:?gstack-paths failed; reinstall with ./setup or /gstack-upgrade}"
   setopt +o nomatch 2>/dev/null || true  # zsh compat
   SLUG=$(./bin/gstack-slug --get SLUG 2>/dev/null)
   ls -t "$GSTACK_STATE_ROOT"/projects/$SLUG/*-test-plan-*.md 2>/dev/null | head -1
   ```
2. **Conversation context:** Prior `/plan-eng-review` or `/plan-ceo-review` test plans.
3. Fall back to git diff only if neither exists.

---

## Phases 1-6: QA Baseline

**Worst-case mode only** (other runs skip this pointer): after Setup, run this pass on the
named component or screen in place of the baseline below; its clear breaks enter Phase 7.

> **STOP.** Before running a worst-case data pass (/qa worst-case or /qa-only worst-case), Read `sections/worst-case.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory in full and follow it.
> Use this host's installed path, never the product working directory or another host's assets.
> If missing or unreadable, report a QA setup blocker and its affected probes as blocked; continue other safe probes (independent functional/static checks). Missing/unreadable assets block required QA.

Follow the shared section's ordered preparation, then run its probe loop.
In that loop, browser runs use qa-patterns.md's Phases 1-6 as techniques (touch: `$B device "iPhone 15"`, then `tap`),
and functional runs use system-functional.md's contract map; neither is a separate workflow.

> **STOP.** Before running the selected target's QA baseline and exploratory probes, with caller-owned authority, Read `sections/exploratory.md` relative to the installed `qa`/`gstack-qa` SKILL.md directory in full and follow it.
> Use this host's installed path, never the product working directory or another host's assets.
> If missing or unreadable, report a QA setup blocker and its affected probes as blocked; continue other safe probes (independent functional/static checks). Missing/unreadable assets block required QA.

Report baseline findings before fixing. Keep browser scores and functional outcomes separate.

---

## Output Structure

Under `$REPORT_DIR`, write `qa-report-{target}-{YYYY-MM-DD}.md` and the browser's
`baseline.json`. Browser `{target}` is a safe hostname.
Browser evidence goes in `screenshots/`: `initial.jpg`,
`issue-NNN-step-N.jpg`, `issue-NNN-result.jpg`, annotated `issue-NNN.png` and
`issue-NNN-after.jpg` (Phase 5 is the before). Functional reports use a safe command/service
label and sanitized command/request/state evidence.

---
## Additional Rules (qa-specific)

**Outside an explicitly approved browser bootstrap:** Only create tests through authorized codification in Phase 8a.5. Never modify CI configuration or weaken existing tests; use new native test files.

When in doubt, stop and ask.
