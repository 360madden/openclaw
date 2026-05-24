# Local OpenClaw Workspace Notes

This checkout is configured as a local AI OpenClaw development workspace.

## Local paths

- Repository: `C:\RIFT MODDING\openclaw`
- OpenClaw state: `.openclaw-state/`
- OpenClaw config: `.openclaw-state/openclaw.json`
- Agent workspace: `.openclaw-workspace/`
- Local pnpm store: `.pnpm-store/`

The state, workspace, and pnpm store paths are excluded locally through `.git/info/exclude` so generated runtime state does not dirty the upstream checkout.

## Launcher

Use the repo-local launcher from PowerShell:

```powershell
.\OpenClaw.Local.ps1 config validate
.\OpenClaw.Local.ps1 onboard
.\OpenClaw.Local.ps1 gateway --help
```

For package scripts, prefix the script name with `pnpm:`:

```powershell
.\OpenClaw.Local.ps1 pnpm:build
.\OpenClaw.Local.ps1 pnpm:ui:build
.\OpenClaw.Local.ps1 pnpm:test
```

## Secrets and providers

Do not commit API keys, tokens, passwords, provider credentials, or generated session logs. Prefer environment variables or OpenClaw secret references during onboarding.

Provider setup is intentionally not preconfigured in this checkout. Start guided setup with:

```powershell
.\OpenClaw.Local.ps1 onboard
```

## Gateway

Run Gateway only after provider/auth setup is complete:

```powershell
.\OpenClaw.Local.ps1 gateway --help
.\OpenClaw.Local.ps1 pnpm:gateway:watch
```

## Upstream and baseline

- Remote: https://github.com/openclaw/openclaw.git
- Initial validated commit: cf46f2e3a0087b33cedbeae352f260767a9bbfed
- Short commit: cf46f2e3a008
- Current local branch for workspace notes/scripts: `local/dev-workspace-setup`

To update from upstream later:

```powershell
git fetch origin
git switch main
git pull --ff-only origin main
```

To pin to this known-good baseline instead of following upstream `main`, create a tag or branch at `a56f4529720b` before pulling newer upstream commits.

## Baseline validation

Initial local validation completed on Windows with Node 24, Corepack, and the repository-pinned pnpm version. Full `pnpm test` is broad and currently includes Windows-sensitive upstream tests; use targeted proof for local launcher/docs changes unless you are validating upstream itself.
