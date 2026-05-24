<#
.SYNOPSIS
Runs OpenClaw from this checkout with local-only state and workspace paths.

.EXAMPLE
.\OpenClaw.Local.ps1 config validate

.EXAMPLE
.\OpenClaw.Local.ps1 gateway:watch
#>
[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]] $OpenClawArgs
)

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSCommandPath
$StateDir = Join-Path $RepoRoot '.openclaw-state'
$WorkspaceDir = Join-Path $RepoRoot '.openclaw-workspace'
$ConfigPath = Join-Path $StateDir 'openclaw.json'
$LocalBin = Join-Path $StateDir 'bin'
$PnpmShim = Join-Path $LocalBin 'pnpm.cmd'

New-Item -ItemType Directory -Force -Path $StateDir, $WorkspaceDir, $LocalBin | Out-Null

if (-not (Test-Path -LiteralPath $PnpmShim)) {
    Set-Content -LiteralPath $PnpmShim -Encoding ASCII -Value @('@echo off', 'corepack pnpm %*')
}

$env:OPENCLAW_STATE_DIR = $StateDir
$env:OPENCLAW_CONFIG_PATH = $ConfigPath
$env:PATH = "$LocalBin;$env:PATH"

if (-not $OpenClawArgs -or $OpenClawArgs.Count -eq 0) {
    Write-Host 'Local OpenClaw environment is active for this command.'
    Write-Host "OPENCLAW_STATE_DIR=$env:OPENCLAW_STATE_DIR"
    Write-Host "OPENCLAW_CONFIG_PATH=$env:OPENCLAW_CONFIG_PATH"
    Write-Host "Workspace=$WorkspaceDir"
    Write-Host ''
    Write-Host 'Usage examples:'
    Write-Host '  .\OpenClaw.Local.ps1 config validate'
    Write-Host '  .\OpenClaw.Local.ps1 onboard'
    Write-Host '  .\OpenClaw.Local.ps1 gateway --help'
    exit 0
}

if ($OpenClawArgs[0] -like 'pnpm:*') {
    $script = $OpenClawArgs[0].Substring(5)
    $rest = if ($OpenClawArgs.Count -gt 1) { $OpenClawArgs[1..($OpenClawArgs.Count - 1)] } else { @() }
    & corepack pnpm $script @rest
    exit $LASTEXITCODE
}

& corepack pnpm openclaw @OpenClawArgs
exit $LASTEXITCODE
