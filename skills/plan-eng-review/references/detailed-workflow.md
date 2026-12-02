# Plan Eng Review — Step 0 Scope Challenge & Recovery Routing

## Engineering review

### Step 0: Scope Challenge

> Before Step 0, require resolved scope. For plan-mode auto-selection, verify you publicly identified the selected plan for this invocation before review work. If missing, send "Scope gate: plan mode — auto-selected B (reviewing <target>)." now; do not claim an earlier announcement that was not shown.

Scope Challenge is mandatory before Section 1. Read the section below: it runs **Review preparation**, then **Scope Challenge**.

**Complexity gate:** while a Scope Challenge complexity question awaits an answer, do not start Section 1, call ExitPlanMode, or write findings or fixes into a plan file. An unchanged copy of the original plan is allowed. An exact prior answer or authorized auto-decision can resolve this gate.

> **STOP.** Before starting the Scope Challenge and full review (after target selection and startup), Read `../sections/review-sections.md` and execute it
> in full. Do not work from memory — that section is the source of truth for this step.

## Recovery routing

At every STOP or failed check, use this route; do not restart.

**Paused question:** Wait for its actual answer without completion telemetry or ExitPlanMode.
Handle a remedy answer under **Record the answer**; handle a selector answer at
its menu. A call with no result that the user may have seen is still pending; do not resend it.

**Repairable write/read failure:** Stop before the dependent question or output.
Use that step's stated recovery, then repeat its full Read-back verification.
If no recovery is specified or it fails, follow **Blocked outcome**. Never turn
a failed permitted save into a chat-only success.

**Late change or missing work:** Return to the affected review stage; new or
reopened choices use Decision procedure. Refresh affected tests, tasks,
dependencies and parallelization. Repeat Approval readiness, then Required
outputs steps 1–4 for changed outputs before choosing navigation again. Unchanged saved outputs
may reuse their successful Review Log. If a final gate discovers stale evidence,
follow **Blocked outcome** first; then resume here.

**Blocked outcome:** Stop the review and report `BLOCKED`, the missing path/work, actual attempts and what is needed to resume. Label complete chat-only output **not persisted**; it supplies no saved-review or completion credit. If startup values and a permitted telemetry command are available, run **Telemetry (run last)** once with `OUTCOME=error` and the actual `ERROR_MESSAGE`/`FAILED_STEP`. Do not call ExitPlanMode. Resume at the failed step using Recovery routing.

**Report-back outcome:** The caller forbids the report file or required Review Log. Present Required outputs steps 1 and 4 as **not persisted**; skip navigation, Read-back, the EXIT PLAN MODE GATE and ExitPlanMode. Run permitted **Telemetry (run last)** with `OUTCOME=success`. Report `DONE` and `PERSISTED: no`; the last line is `PERSIST: ` plus the filled `gstack-review-log` command for the caller to run. No saved-review credit until then.
