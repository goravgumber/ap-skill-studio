---
name: ap-skills
description: >-
  AP Skill Studio catalogue, slash-command directory, dependency status, and task-mode presets.
  Use when the user runs /ap-skills, asks which skills are installed, needs help choosing a
  skill or workflow preset, or wants to orchestrate Founder, Product, Build, Design, Growth,
  Research, or Ship modes across AP profiles.
---

# AP Skill Studio — Master Catalogue & Mode Selector

You are navigating **AP Skill Studio**, the curated Antigravity skill ecosystem for Windows 10 across AP profiles (`p1`–`p4`).

- **Canonical Studio Location:** `%LOCALAPPDATA%\ap\skill-studio` (or `$env:AP_DATA_DIR\skill-studio` when `AP_DATA_DIR` is overridden).
- **Master Catalogue & Manifest:** Read [CATALOGUE.md](../../catalog/CATALOGUE.md) or `catalog/manifest.json` in the AP Skill Studio repository/directory if you need exact source SHAs, licenses, or synchronization status (note: when loaded from a profile's `~/.gemini/config/skills/ap-skills`, check `<AP_DATA_DIR>\skill-studio\CATALOGUE.md` and `manifest.json` directly).

---

## Task Presets (Orchestration Modes)

When the user asks for a mode below, **orchestrate the listed skills in sequence** using progressive disclosure (load each skill only at the step where it is needed—do not dump every skill's instructions up front):

| Preset | Goal | Skill Sequence |
| --- | --- | --- |
| **Founder Mode** | Validate idea, stress-test assumptions, define business wedge | `/founder-review` -> `/idea-validation` -> `/competitive-intelligence` -> `/investor-pitch` |
| **Product Mode** | Customer discovery, strategy, PRD, and KPIs | `/customer-discovery` -> `/product-strategy` -> `/prd` -> `/product-metrics` |
| **Build Mode** | Brainstorm, plan, TDD implementation, verify, review | `/brainstorming` -> `/writing-plans` -> `/test-driven-development` -> `/verification-before-completion` -> `/requesting-code-review` |
| **Design Mode** | Design system, UI craft, audit, polish, or redesign | `/ui-ux-pro-max` -> `/impeccable` -> `/design-taste-frontend` or `/redesign-existing-projects` |
| **Growth Mode** | Brand voice, launch plan, copy, CRO, SEO, natural editing | `/brand-profile` -> `/gtm-launch` -> `/copywriting` -> `/cro` -> `/seo-audit` -> `/humanize` |
| **Research Mode** | Market/sentiment synthesis, codebase graphs, structured specs | `/last30days` or `/doc-coauthoring` -> `/graphify` -> `/competitive-intelligence` -> `/customer-research` |
| **Ship Mode** | Eng review, adversarial code review, QA, final verification | `/plan-eng-review` -> `/review` -> `/qa` -> `/verification-before-completion` |

---

## Installed Skills & Slash Commands (57 Bundled Skills + Opt-In External Packs)

### 1. Custom Founder, Product & Utility Pack (12)
- `/ap-skills` — This catalogue, skill selector, and 7 mode presets.
- `/founder-review` — Stress-test idea severity, distribution, unit economics, risks, 7-day falsification test.
- `/idea-validation` — Pain frequency, status quo, WTP hypothesis, MVP validation ladder.
- `/customer-discovery` — Mom Test non-leading interview scripts, JTBD, evidence synthesis.
- `/product-strategy` — ICP/anti-ICP, positioning, wedge, "we will not" choices, phased roadmap.
- `/prd` — (Also covers `prd-writer`) Scope, user stories, Given/When/Then acceptance criteria, edge cases, NFRs.
- `/pricing` — (Also covers `pricing-packaging`) Value metric, tier fences, WTP research, unit economics.
- `/gtm-launch` — Stage diagnosis, early customer acquisition channels, T-14..T+14 launch plan.
- `/product-metrics` — North Star metric, AARRR KPI tree, event taxonomy, anti-vanity guardrails.
- `/competitive-intelligence` — Evidence-backed competitor matrix, mined complaints, strategic wedge.
- `/investor-pitch` — 10-slide narrative, bottom-up market math, defensible assumptions, tough Q&A.
- `/humanize` — Naturalness & genuine voice editor (strips AI tells; never fabricates or games AI detectors).

### 2. Engineering Pack (15)
**Superpowers (MIT — obra/superpowers):**
- `/brainstorming` — Clarify intent, trade-offs, and design doc before building. *(Windows note: `scripts/server.cjs` works with Node; `.sh` helpers require Git Bash.)*
- `/writing-plans` — Detailed step-by-step implementation plans.
- `/test-driven-development` — Strict RED-GREEN-REFACTOR test-first workflow.
- `/systematic-debugging` — Root-cause investigation before patching.
- `/verification-before-completion` — Require fresh command/test output before claiming done.
- `/requesting-code-review` — Dispatch structured code review against requirements.
- `/using-git-worktrees` — Isolated git worktrees for parallel/clean feature work.
- `/dispatching-parallel-agents` — Fan out independent investigations/tasks across subagents.

**GStack (MIT — garrytan/gstack) — *Host Status: Experimental on Antigravity CLI*:**
- `/office-hours` — YC-style diagnostic & builder brainstorm.
- `/plan-ceo-review` — Founder/CEO-lens scope & ambition challenge on plans.
- `/plan-eng-review` — Architecture, failure modes, data flow, and test matrix review.
- `/plan-design-review` — Interactive design-plan audit before coding.
- `/plan-devex-review` — Developer experience, onboarding, CLI/API ergonomics review.
- `/review` — Multi-specialist pre-landing diff & security/reliability review.
- `/qa` — Structured QA plan & verification. *(Note: GStack's compiled `browse` binary & `bun` are NOT installed; browser QA falls back to local tests/static verification or user-approved Playwright/browser steps.)*

### 3. Design Pack (4)
- `/ui-ux-pro-max` — Searchable local CSV engine (`python scripts/search.py`, zero external deps) covering 80 styles, 194 palettes, 74 font pairings, 141 UX rules, **20 GSAP presets**, 23 stacks.
- `/impeccable` — Comprehensive design critique, audit, polish, typeset, colorize, layout, animate, harden, onboard (`reference/*.md`). *(Optional `impeccable.cmd` binary not pre-downloaded; falls back cleanly to direct context reading.)*
- `/design-taste-frontend` — Metric-driven frontend architecture & RSC/Tailwind guardrails. *(Project framework, brand, and a11y always take precedence.)*
- `/redesign-existing-projects` — Scan -> Diagnose -> Fix upgrade workflow for existing UIs.

### 4. Research Pack (3)
- `/doc-coauthoring` — Structured context gathering, iterative spec/doc drafting, reader verification.
- `/graphify` — Codebase & document knowledge graph workflow. *(Dependency: `graphifyy` Python package is **NOT installed** by default; install optionally via `pip install graphifyy` before running CLI graph builds.)*
- `/last30days` — Multi-source last-30-days community/market research (Python 3.12+ script). *(Optional external API keys not configured by default; browser-cookie harvesting disabled for safety.)*

### 5. Marketing & Personal Brand Pack (19)
**MarketingSkills (MIT — coreyhaines31/marketingskills):**
- `/copywriting`, `/copy-editing`, `/customer-research`, `/content-strategy`, `/marketing-psychology`, `/competitor-profiling`, `/mkt-pricing` *(prefixed to avoid collision with custom `/pricing`)*, `/launch`, `/cro`, `/seo-audit`.

**Social Media Skills (MIT — social-media-skills/skills):**
- `/brand-profile`, `/voice-builder`, `/social-strategy`, `/content-calendar`, `/linkedin-post-writer`, `/reels-script`, `/carousel-writer`, `/analytics-and-reporting`, `/hook-writer`.

### 6. Creative & Video Pack (4 Bundled + 1 Opt-In)
- `/hyperframes`, `/hyperframes-cli`, `/motion-doctrine`, `/cut-the-curve` — HTML/CSS/JS-to-MP4 video authoring and **GSAP** velocity-matched motion choreography. *(HyperFrames CLI `npx hyperframes` NOT preinstalled globally.)*
- *Opt-in upstream (`remotion-best-practices`):* Not bundled in the public repo due to Remotion's source-available license (`remotion-dev/skills` `"private": true`); install directly from upstream (`npx skills add remotion-dev/skills`) if eligible under Remotion's license.

---

## Skipped / Pending Dependency Approval
- **`agent-browser`** (`vercel-labs/agent-browser`): **Not installed.** Requires global CLI/binary + Chromium download; withheld pending explicit dependency approval.
- **User-local custom skills** (any existing skills in `%USERPROFILE%\.gemini\config\skills\`): Preserved untouched in ordinary Windows home; never overwritten silently by AP Skill Studio.

## Example Prompts
- *"Run **Founder Mode** (`/ap-skills`) on my idea for an AI compliance copilot for Indian fintechs."*
- *"Use `/prd` to spec a multi-profile backup export feature for AP."*
- *"Run `/ui-ux-pro-max` + `/impeccable` to critique and polish our dashboard layout."*
- *"Use `/brand-profile` and `/voice-builder` to capture my writing style before drafting `/linkedin-post-writer` posts."*
