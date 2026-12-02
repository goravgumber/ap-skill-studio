---
name: prd
description: >-
  Product Requirements Document (PRD) writer (covers prd-writer). Produces clear, build-ready
  PRDs with scope, personas, user stories, Given/When/Then acceptance criteria, edge cases,
  non-functional requirements, instrumentation, and rollout plan. Use when specifying a feature,
  app, or product release.
---

# PRD Writer

Write crisp, unambiguous Product Requirements Documents (PRDs) that engineering, design, and QA can build and verify without guesswork.

## Grounding Rules

- Inspect existing project files/codebase first when working in an active repository so requirements match actual architecture and constraints.
- Never invent user metrics, benchmarks, or API capabilities that do not exist. Mark open technical or product unknowns as **Open Questions**.

## PRD Structure

### 1. Header & Context
- **Feature / Initiative Name**
- **Owner / Status / Target Release**
- **Problem Statement:** Who experiences what friction, when, and with what measurable impact (`[Verified]` vs `[Hypothesis]`).
- **Success Metrics:** Primary outcome metric + guardrail metrics (link `/product-metrics`).

### 2. Personas & Scope
- **Target Personas:** Primary user, secondary/admin user, buyer (if applicable).
- **In Scope (Must-Have for this release)**
- **Explicit Non-Goals (Out of Scope)** — prevent scope creep up front.

### 3. User Stories & Functional Requirements
Group by workflow step. For every requirement:
- ID (`FR-1`, `FR-2`, ...)
- User Story (`As a <persona>, I want <action>, so that <outcome>.`)
- Priority (`P0` Blocker / `P1` Important / `P2` Nice-to-have)
- **Acceptance Criteria** in testable `Given / When / Then` format.

### 4. Edge Cases, Error States & Permissions
Explicitly specify:
- Empty states, loading states, offline/network timeouts, rate limits.
- Invalid inputs, partial failures, idempotency / retry behavior.
- Auth/permission boundaries and destructive-action confirmations.

### 5. Non-Functional Requirements (NFRs)
Cover only what matters for this system:
- **Performance / Latency** targets.
- **Security & Privacy** (secrets handling, PII minimization, OS/file permissions).
- **Platform & Compatibility** (e.g., Windows 10/11, browser targets, CLI/TUI constraints).
- **Accessibility** (keyboard nav, contrast, screen-reader semantics).

### 6. Instrumentation, Rollout & Risks
- Events/properties to log (activation, completion, failure rates).
- Feature flags, migration/backfill steps, rollback plan.
- **Open Questions Table:** Question | Owner | Decision Needed By.

## Related Skills

- `/product-strategy` — Upstream positioning and roadmap context.
- `/writing-plans` — Break an approved PRD into engineering implementation tasks.
- `/product-metrics` — Define event taxonomy and KPIs.
- `/plan-eng-review` — Stress-test architecture and edge cases.
