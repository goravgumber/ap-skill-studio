---
name: pricing
description: >-
  Pricing and packaging strategist (covers pricing-packaging). Develops pricing hypotheses,
  value metrics, tier architecture, willingness-to-pay research, unit-economics checks, and
  pricing experiments. Use when monetizing a product, designing SaaS tiers, or revising prices.
---

# Pricing & Packaging

Design monetization models that align price with customer value, maximize adoption-to-revenue conversion, and protect unit economics.

## Grounding Rules

- **Never fabricate willingness-to-pay surveys, competitor prices, or conversion lifts.**
- Mark competitor prices as `[Verified]` only if checked via cited source/page; otherwise mark `[Unverified — verify before publishing]`.
- Label all price points and conversion assumptions as `[Hypothesis]`.

## Pricing & Packaging Workflow

### 1. Value Metric Selection
Identify the unit that scales naturally as the customer gets more value (e.g., active seats, usage units, workspaces, volume processed, revenue/savings unlocked):
- Easy for the buyer to understand and predict before purchase?
- Aligns with your underlying COGS / AI inference / infrastructure costs?
- Expands naturally as successful customers grow?

### 2. Packaging & Tier Architecture
Design clean tiers (typically 2–3 core tiers + optional Enterprise) without confusing feature matrices:
- **Entry / Starter (or Free/Trial):** Designed for rapid time-to-value and clear upgrade trigger (usage cap, collaboration, or workflow automation—never crippling core reliability/security).
- **Pro / Growth (Core Anchor):** Built for the primary ICP's full daily workflow.
- **Team / Business:** Governance, shared workspaces, audit/priority support, higher limits.
- Explicitly define **fences** (what separates tiers) and **add-ons** (high-variance cost items like heavy API/AI volume).

### 3. Willingness-to-Pay (WTP) Research Plan
Recommend practical validation before locking code/billing:
- **Van Westendorp Price Sensitivity Meter** (4 questions: too cheap, bargain, expensive, too expensive).
- **Anchored Trade-Off / Concierge Quote:** Present 2–3 real packages in live sales/discovery calls and observe hesitation or immediate acceptance.
- **Value-ROI Anchor:** Quantify hours saved or revenue protected vs. proposed price (target clear 5x–10x perceived ROI).

### 4. Unit Economics & Margin Sanity Check
- Estimate variable cost per active user/unit (LLM tokens, compute, storage, payment fees).
- Stress-test heavy/power-user edge cases so flat-rate tiers cannot go negative-margin.

### 5. Rollout & Experimentation Plan
- New-user pricing tests (cohort/page test, grandfathering policy for existing users).
- Metrics to monitor: Trial-to-Paid %, ARPU, Net Dollar Retention, Refund/Churn reasons.

## Related Skills

- `/mkt-pricing` — Marketing pricing-page teardowns and copy optimization.
- `/idea-validation` — Validate WTP early.
- `/gtm-launch` — Package launch offers and design-partner discounts.
- `/product-metrics` — Track ARPU, LTV/CAC, and expansion revenue.
