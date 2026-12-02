# AP Skill Studio — Master Skill-Selection Catalogue

Curated Antigravity CLI skill ecosystem for Windows 10/11 and AP (Antigravity Profiles) `p1`–`p4`.

- **Bundled Skills:** `57` (12 custom + 45 permissive upstream)
- **Profile Discovery Target:** `<profile_home>\.gemini\config\skills\<skill-name>\SKILL.md`
- **Plugin Validation:** `agy plugin validate --strict .` (`0` errors, `0` warnings; every root `SKILL.md` is `< 20,000` bytes with progressive-disclosure `references/`)

## Task Orchestration Presets

| Preset | Goal | Skill Sequence |
| --- | --- | --- |
| **Founder Mode** | Validate idea, stress-test assumptions, define wedge | `/founder-review` -> `/idea-validation` -> `/competitive-intelligence` -> `/investor-pitch` |
| **Product Mode** | Customer discovery, strategy, PRD, and KPIs | `/customer-discovery` -> `/product-strategy` -> `/prd` -> `/product-metrics` |
| **Build Mode** | Brainstorm, plan, TDD, verify, and review | `/brainstorming` -> `/writing-plans` -> `/test-driven-development` -> `/verification-before-completion` -> `/requesting-code-review` |
| **Design Mode** | Design system, UI craft, audit, polish, or redesign | `/ui-ux-pro-max` -> `/impeccable` -> `/design-taste-frontend` / `/redesign-existing-projects` |
| **Growth Mode** | Brand voice, GTM launch, copy, CRO, SEO, natural edit | `/brand-profile` -> `/gtm-launch` -> `/copywriting` -> `/cro` -> `/seo-audit` -> `/humanize` |
| **Research Mode** | Market sentiment, specs, codebase graphs, research | `/last30days` / `/doc-coauthoring` -> `/graphify` -> `/competitive-intelligence` -> `/customer-research` |
| **Ship Mode** | Engineering review, diff review, QA, verification | `/plan-eng-review` -> `/review` -> `/qa` -> `/verification-before-completion` |

## Bundled Skills by Category

### Catalogue (1)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/ap-skills` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |

### Founder & Product (10)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/founder-review` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/idea-validation` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/customer-discovery` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/product-strategy` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/prd` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/pricing` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/gtm-launch` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/product-metrics` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/competitive-intelligence` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |
| `/investor-pitch` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |

### Personal Brand & Writing (1)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/humanize` | `local/ap-skill-studio` | `1.0.0` (`local`) | MIT (AP Skill Studio) | `native` | None |

### Engineering (15)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/brainstorming` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | Node.js (optional visual companion) |
| `/writing-plans` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | None |
| `/test-driven-development` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | None |
| `/systematic-debugging` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | None |
| `/verification-before-completion` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | None |
| `/requesting-code-review` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | None |
| `/using-git-worktrees` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | Git (worktrees) |
| `/dispatching-parallel-agents` | `obra/superpowers` | `7.0.2` (`22f0b463e7`) | MIT | `native-adapted` | None |
| `/office-hours` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |
| `/plan-ceo-review` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |
| `/plan-eng-review` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |
| `/plan-design-review` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |
| `/plan-devex-review` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |
| `/review` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |
| `/qa` | `garrytan/gstack` | `1.106.2` (`245281c0a8`) | MIT | `experimental` | Optional: GStack browse/bun binary (NOT installed) |

### Design (4)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/ui-ux-pro-max` | `nextlevelbuilder/ui-ux-pro-max-skill` | `-` (`1edeab8d34`) | MIT | `native-adapted` | Python 3 (installed; stdlib only) |
| `/impeccable` | `pbakaus/impeccable` | `4.13.0` (`e07e9f2b3e`) | Apache-2.0 | `native-adapted` | Optional: impeccable engine binary (not pre-downloaded; graceful fallback enabled) |
| `/design-taste-frontend` | `tyfarrago-hub/taste` | `-` (`acbb3e9c90`) | MIT | `native-adapted` | None |
| `/redesign-existing-projects` | `tyfarrago-hub/taste` | `-` (`acbb3e9c90`) | MIT | `native-adapted` | None |

### Research (3)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/doc-coauthoring` | `anthropics/skills` | `-` (`e4bb5d960d`) | Apache-2.0 | `native` | None |
| `/graphify` | `Graphify-Labs/graphify` | `0.9.124` (`d249de3670`) | Apache-2.0 / MIT | `native-adapted` | Python package `graphifyy` (NOT installed; optional `pip install graphifyy`) |
| `/last30days` | `mvanhorn/last30days-skill` | `4.8.1` (`d82c139d80`) | MIT | `native-adapted` | Python 3.12+ (installed) | Keys: Optional (unconfigured): OPENAI_API_KEY, XAI_API_KEY, SCRAPECREATORS_API_KEY, BRAVE_API_KEY, PERPLEXITY_API_KEY, APIFY_API_TOKEN, X_BEARER_TOKEN |

### Marketing & Growth (10)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/copywriting` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/copy-editing` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/customer-research` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/content-strategy` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/marketing-psychology` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/competitor-profiling` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/mkt-pricing` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native-adapted` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/launch` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/cro` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |
| `/seo-audit` | `coreyhaines31/marketingskills` | `-` (`68882ca594`) | MIT | `native` | None | Keys: Optional third-party tools referenced in docs (Ahrefs/GA4 etc.; not required) |

### Personal Brand & Social (9)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/brand-profile` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/voice-builder` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/social-strategy` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/content-calendar` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/linkedin-post-writer` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/reels-script` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/carousel-writer` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/analytics-and-reporting` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |
| `/hook-writer` | `social-media-skills/skills` | `-` (`f28cef2b70`) | MIT | `native-adapted` | None |

### Creative & Video (4)

| Slash Command | Source | Version / SHA | License | Host Status | Dependencies / Notes |
| --- | --- | --- | --- | --- | --- |
| `/hyperframes` | `heygen-com/hyperframes` | `-` (`e023664321`) | Apache-2.0 | `native-adapted` | Optional per-project: HyperFrames CLI / Chromium / GSAP (NOT installed globally) |
| `/hyperframes-cli` | `heygen-com/hyperframes` | `-` (`e023664321`) | Apache-2.0 | `native-adapted` | Optional per-project: HyperFrames CLI / Chromium / GSAP (NOT installed globally) |
| `/motion-doctrine` | `heygen-com/hyperframes` | `-` (`e023664321`) | Apache-2.0 | `native-adapted` | Optional per-project: HyperFrames CLI / Chromium / GSAP (NOT installed globally) |
| `/cut-the-curve` | `heygen-com/hyperframes` | `-` (`e023664321`) | Apache-2.0 | `native-adapted` | Optional per-project: HyperFrames CLI / Chromium / GSAP (NOT installed globally) |

## Excluded / Opt-In External Skills

| Candidate | Source | License | Reason |
| --- | --- | --- | --- |
| `remotion-best-practices` | https://github.com/remotion-dev/skills | Remotion License (source-available / commercial above 3-person company; package marked private: true) | Not redistributed in this public repository to respect Remotion AG's licensing and redistribution terms. Users eligible under Remotion's Free or Company License may install directly via `npx skills add remotion-dev/skills`. |
| `agent-browser` | https://github.com/vercel-labs/agent-browser | Apache-2.0 | CLI tool requiring global executable + Chromium browser binary download; withheld pending explicit dependency approval. |
| `taste (32 overlapping skills)` | https://github.com/tyfarrago-hub/taste | MIT | Duplicated impeccable and ui-ux-pro-max commands/workflows; only design-taste-frontend and redesign-existing-projects were selected. |
| `anthropics/skills (docx, pdf, pptx, xlsx, webapp-testing, claude-api, etc.)` | https://github.com/anthropics/skills | Apache-2.0 | Assumed Linux container runtimes (LibreOffice soffice, pdftoppm, tesseract, preinstalled npm packages) or Claude-specific APIs. |
| `gstack (non-requested 64 skills)` | https://github.com/garrytan/gstack | MIT | Excluded iOS-specific, Conductor-specific, gbrain, and browser-binary-dependent skills to prevent bloat. |
| `marketingskills (43 remaining) & social-media-skills (97 remaining)` | coreyhaines31/marketingskills & social-media-skills/skills | MIT | Curated to high-signal core marketing & personal-brand workflows; excluded niche tool/platform-specific bloat. |
