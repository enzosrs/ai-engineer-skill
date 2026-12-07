<#
.SYNOPSIS
    One-command setup for ai-engineer-skill (precision-ai-engineer).
.DESCRIPTION
    1. Installs precision-ai-engineer into Antigravity (~/.agents/skills) and detected agents.
    2. Checks Node.js / npm / TypeScript tooling (installs Node LTS via winget if missing).
    3. Safely registers chrome-devtools-mcp in ~/.gemini/config/mcp_config.json (with backup).
#>
[CmdletBinding()]
param(
    [switch]$AllClients,
    [switch]$SkipTools,
    [switch]$DryRun
)

$ErrorActionPreference = "Continue"
$SkillName = "precision-ai-engineer"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

$nodeDir = Join-Path $env:LOCALAPPDATA "Programs\nodejs"
$env:PATH = "$nodeDir;" + [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [Environment]::GetEnvironmentVariable("Path", "User")

function Copy-CleanSkill {
    param([string]$Source, [string]$Dest)
    if ($DryRun) {
        Write-Host "  [DRY-RUN] Would install skill -> $Dest" -ForegroundColor Yellow
        return
    }
    if (Test-Path $Dest) { Remove-Item -Recurse -Force $Dest }
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    Get-ChildItem -Path $Source -Force | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination (Join-Path $Dest $_.Name) -Recurse -Force
    }
    Write-Host "  [INSTALLED] $Dest" -ForegroundColor Green
}

Write-Host "=== 1. Installing Skill ($SkillName) ===" -ForegroundColor Cyan
$candidates = @(
    @{ Name = "Antigravity / Universal"; Root = (Join-Path $env:USERPROFILE ".agents"); Always = $true },
    @{ Name = "Claude Code";             Root = (Join-Path $env:USERPROFILE ".claude"); Always = $false },
    @{ Name = "Cursor";                  Root = (Join-Path $env:USERPROFILE ".cursor"); Always = $false },
    @{ Name = "OpenAI Codex";            Root = (Join-Path $env:USERPROFILE ".codex");  Always = $false }
)
foreach ($c in $candidates) {
    if ($AllClients -or $c.Always -or (Test-Path $c.Root)) {
        $dest = Join-Path (Join-Path $c.Root "skills") $SkillName
        Copy-CleanSkill -Source $RepoRoot -Dest $dest
    }
}

if (-not $SkipTools) {
    Write-Host "`n=== 2. Checking Frontend & Verification Runtimes ===" -ForegroundColor Cyan
    if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
        if (Get-Command winget -ErrorAction SilentlyContinue) {
            if ($DryRun) {
                Write-Host "  [DRY-RUN] Would install OpenJS.NodeJS.LTS via winget" -ForegroundColor Yellow
            } else {
                Write-Host "  Installing Node.js LTS via winget..." -ForegroundColor Yellow
                winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
                $env:PATH = "$nodeDir;$env:PATH"
            }
        } else {
            Write-Host "  [WARN] Node.js not found and winget unavailable. Install Node.js v20+ manually." -ForegroundColor Yellow
        }
    } else {
        Write-Host ("  [OK] node " + (& node -v)) -ForegroundColor Green
    }

    Write-Host "`n=== 3. Configuring chrome-devtools-mcp (Antigravity) ===" -ForegroundColor Cyan
    $mcpPath = Join-Path $env:USERPROFILE ".gemini\config\mcp_config.json"
    if (-not $DryRun) {
        New-Item -ItemType Directory -Force -Path (Split-Path $mcpPath -Parent) | Out-Null
        if (Test-Path $mcpPath) {
            Copy-Item -Path $mcpPath -Destination "$mcpPath.bak" -Force
            $cfg = Get-Content $mcpPath -Raw | ConvertFrom-Json
        } else {
            $cfg = [pscustomobject]@{ mcpServers = [pscustomobject]@{} }
        }
        if (-not $cfg.mcpServers) { $cfg | Add-Member -NotePropertyName mcpServers -NotePropertyValue ([pscustomobject]@{}) -Force }
        if (-not ($cfg.mcpServers.PSObject.Properties.Name -contains "chrome-devtools-mcp")) {
            $entry = [pscustomobject]@{
                command = "npx"
                args    = @("-y", "chrome-devtools-mcp@latest")
            }
            $cfg.mcpServers | Add-Member -NotePropertyName "chrome-devtools-mcp" -NotePropertyValue $entry -Force
            $cfg | ConvertTo-Json -Depth 10 | Set-Content -Path $mcpPath -Encoding UTF8
            Write-Host "  [ADDED] chrome-devtools-mcp -> $mcpPath" -ForegroundColor Green
        } else {
            Write-Host "  [OK] chrome-devtools-mcp already registered in $mcpPath" -ForegroundColor Green
        }
    } else {
        Write-Host "  [DRY-RUN] Would ensure chrome-devtools-mcp in $mcpPath" -ForegroundColor Yellow
    }
}

Write-Host "`nSetup complete! Activate by asking your agent to use 'precision-ai-engineer'." -ForegroundColor Cyan
