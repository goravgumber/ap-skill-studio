# External & Opt-In Skills (Not Bundled in Public Repository)

AP Skill Studio intentionally excludes packs that either carry non-OSI redistribution restrictions or require downloading large external CLI binaries/runtimes.

## 1. Remotion Skills (`remotion-dev/skills`)

- **Upstream:** `https://github.com/remotion-dev/skills` (inspected commit `10b5cd071dbddba63e0cf14f651a0dea529eae53`, v`4.0.548`)
- **Why not bundled:** `@remotion/skills` is marked `"private": true` in `package.json` without a permissive MIT/Apache license file, and Remotion is governed by the [Remotion License](https://www.remotion.dev/docs/license) (free for individuals, teams with ≤3 employees, non-profits, or non-commercial evaluation; Company License required otherwise; no relicensing of derivatives).
- **Opt-in installation (if eligible under Remotion's License):**
  ```powershell
  npx skills add remotion-dev/skills
  ```
  Or inside a Remotion project:
  ```powershell
  npx remotion skills add
  ```

## 2. Agent Browser (`vercel-labs/agent-browser`)

- **Upstream:** `https://github.com/vercel-labs/agent-browser` (inspected commit `9a5f8e8a88ad01f63ec775c30773e506bd5c23e`, v`0.45.0`, Apache-2.0)
- **Why not bundled:** Requires installing a global CLI executable (`agent-browser`) and downloading a Chromium browser binary.
- **Opt-in installation:** Review upstream documentation at `https://github.com/vercel-labs/agent-browser` before approving and installing the CLI and browser binary.

## 3. Optional Runtimes for Bundled Skills

The following bundled skills work cleanly as guidance/workflows out of the box, while their optional local/external engines are **not installed** by AP Skill Studio:
- `/graphify` — Requires `pip install graphifyy` (Python `>=3.11.5`) for automated AST/knowledge-graph generation.
- `/last30days` — Runs keyless public sources on Python 3.12+; optional API keys (`OPENAI_API_KEY`, `XAI_API_KEY`, `SCRAPECREATORS_API_KEY`, `BRAVE_API_KEY`, `PERPLEXITY_API_KEY`, `APIFY_API_TOKEN`, `X_BEARER_TOKEN`) are not configured.
- `/qa` (GStack) — GStack's `bun`-compiled `browse` binary is not bundled on Windows; QA falls back to static checks, test suites, or manual/user-approved verification.
- `/hyperframes` & `/hyperframes-cli` — Require Node.js (`npx hyperframes`) per video project when rendering MP4 output.
- `/impeccable` — Optional `scripts/impeccable.cmd` engine binary is not pre-downloaded; direct fallback to `PRODUCT.md`/`DESIGN.md` works natively.
