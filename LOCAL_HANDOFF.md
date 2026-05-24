# OpenClaw Local Dev Workspace Handoff — 2026-05-24

## Current state

- Workspace: `C:\RIFT MODDING\openclaw`
- Project: AI OpenClaw from `https://github.com/openclaw/openclaw.git`
- Branch: `local/dev-workspace-setup`
- Upstream baseline: `origin/main` at `cf46f2e3a0087b33cedbeae352f260767a9bbfed`
- Local setup commit: `082712d8f1 Add local OpenClaw workspace launcher`
- Local state/config/workspace are kept under the repo and excluded via `.git/info/exclude`:
  - `.openclaw-state/`
  - `.openclaw-workspace/`
  - `.pnpm-store/`

## Local files added

- `OpenClaw.Local.ps1` — PowerShell launcher that sets local-only OpenClaw env vars and provides a local `pnpm` shim through Corepack.
- `SETUP_NOTES.md` — local setup notes, launch commands, secrets policy, upstream update instructions, and baseline commit info.

## How to run

```powershell
Set-Location 'C:\RIFT MODDING\openclaw'
.\OpenClaw.Local.ps1 config validate
.\OpenClaw.Local.ps1 onboard --auth-choice openai-codex
.\OpenClaw.Local.ps1 pnpm:gateway:watch
```

For ChatGPT Pro subscription auth, use `openai-codex`, not `openai-api-key`. API keys/API billing were intentionally not configured.

## Validation completed

Passed:

- `corepack pnpm install --store-dir .pnpm-store`
- `.\OpenClaw.Local.ps1 config validate`
- `.\OpenClaw.Local.ps1 gateway --help`
- `.\OpenClaw.Local.ps1 pnpm:build`
- `.\OpenClaw.Local.ps1 pnpm:ui:build`
- `git diff --check HEAD~1..HEAD`
- final `git status --short --branch`

Not clean:

- `.\OpenClaw.Local.ps1 pnpm:test` was attempted but stopped after broad Windows-sensitive upstream failures/stalls. Failures appeared unrelated to local launcher/docs and included PTY signal handling, Linux `/tmp` path expectations, Linux process wrapping, and POSIX file permission assumptions.

## Immediate next action

Run onboarding with subscription auth and stop at any browser/login prompt:

```powershell
.\OpenClaw.Local.ps1 onboard --auth-choice openai-codex
```

After onboarding succeeds:

```powershell
.\OpenClaw.Local.ps1 config validate
.\OpenClaw.Local.ps1 pnpm:gateway:watch
```

## Guardrails

- Do not paste ChatGPT cookies, browser tokens, or session secrets into files.
- Do not choose `openai-api-key` unless separate OpenAI API billing is intended.
- Keep `.openclaw-state/`, `.openclaw-workspace/`, `.pnpm-store/`, logs, and credentials untracked.
- Prefer targeted tests on native Windows; full `pnpm:test` currently includes upstream Windows-sensitive failures.
