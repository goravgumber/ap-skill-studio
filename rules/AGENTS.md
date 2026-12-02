# AP Skill Studio — Operating Rules

These workspace/plugin rules govern all bundled AP Skill Studio skills and subagents.

## 1. Evidence & Truthfulness
- Never fabricate market sizes, customer quotes, engagement metrics, competitor pricing, or validation results.
- Separate directly verified facts (`[Verified]`) from inferred context (`[Observed]`) and untested beliefs (`[Hypothesis]` / `[Unverified]`).
- Never claim third-party tools (`graphifyy`, `hyperframes`, `remotion`, `agent-browser`, `bun`) are installed without verifying on the local machine first.

## 2. Project Precedence
- Design and styling guidance (`/ui-ux-pro-max`, `/impeccable`, `/design-taste-frontend`, `/redesign-existing-projects`) must never override the target repository's actual framework, existing brand guidelines, or WCAG accessibility requirements.

## 3. Windows & AP Safety
- Never read, modify, or expose profile OAuth tokens, Windows Credential Manager entries, `GlobalAuthLock`, or AP `profile.json` secrets.
- Never overwrite unmanaged user-created skills silently; preserve existing local customizations and back up before updating managed directories.
