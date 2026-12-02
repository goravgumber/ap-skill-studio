---
name: product-metrics
description: >-
  Define North Star metrics, activation, retention, conversion, engagement, churn, and revenue
  KPIs with exact formulas, event taxonomies, and anti-vanity guardrails. Use when setting up
  product analytics, designing a KPI tree, or diagnosing funnel drop-off.
---

# Product Metrics & KPI Architecture

Design an honest, decision-driving measurement system that tracks real customer value rather than vanity impressions.

## Grounding Rules

- **Never fabricate baseline metrics, benchmarks, or cohort retention percentages.**
- Every rate metric must divide **matching closed time windows** (never divide partial-period outcomes by full-period spend/signups).
- Distinguish **Leading Indicators** (activation, core action frequency) from **Lagging Outcomes** (MRR, net retention, LTV).

## Metrics Design Protocol

### 1. North Star Metric (NSM)
Define ONE metric that captures recurring value delivered to the customer AND predicts long-term revenue:
- **Formula:** Exact numerator, denominator (if rate), and time window.
- **Why it is NOT vanity:** Explain why it cannot be gamed without real user value.
- **Counter-Metric / Guardrail:** What prevents optimizing the NSM at the expense of quality, cost, or trust (e.g., error rate, refund rate, margin per action)?

### 2. AARRR / Lifecycle Metric Tree
Specify exact definitions for each stage:
- **Acquisition:** Qualified visitors / signups by source (not raw pageviews).
- **Activation:** The exact "Aha! moment" milestone + target time-to-value window (e.g., `% of new signups completing core action X within 24h / 7d`).
- **Engagement:** Core action depth & frequency (DAU/WAU/MAU stickiness *scoped to the core value event*, not passive logins).
- **Retention & Churn:** Cohort retention (`D1`, `D7`, `D30` or `M1`, `M3`), logo churn, and revenue/net dollar retention (NDR).
- **Conversion & Revenue:** Free/Trial-to-Paid %, ARPU, Expansion MRR, Payback period.

### 3. Event Instrumentation Spec
Produce a clean event tracking table:
`Event Name (snake_case)` | `Trigger Condition` | `Required Properties` | `KPI Powered`.

### 4. Diagnostic & Cadence Playbook
- **Weekly Review:** Activation funnel drop-offs + support/error spikes.
- **Monthly Cohort Review:** Retention curves flattening vs decaying to zero.
- **Decision Thresholds:** What metric movement triggers an engineering fix vs UX redesign vs positioning change.

## Related Skills

- `/prd` — Embed success metrics and events into feature specs.
- `/analytics` — GA4, PostHog, Mixpanel, and GTM implementation patterns.
- `/cro` — Improve funnel conversion bottlenecks.
- `/analytics-and-reporting` — Social/content signal metrics.
