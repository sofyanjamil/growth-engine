# growth-engine installer (Windows PowerShell)
# Usage: iwr -useb https://raw.githubusercontent.com/sofyanjamil/growth-engine/main/scripts/install.ps1 | iex
$ErrorActionPreference = 'Stop'

$RepoUrl   = 'https://github.com/sofyanjamil/growth-engine'
$PluginDir = Join-Path $env:USERPROFILE '.claude\plugins\growth-engine'
$ParentDir = Split-Path -Parent $PluginDir

Write-Host 'growth-engine installer' -ForegroundColor Cyan
Write-Host ('  target: {0}' -f $PluginDir)
Write-Host ''

# Verify git is installed
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host 'git not found. Install git first: https://git-scm.com/downloads' -ForegroundColor Yellow
    exit 1
}

# Ensure parent dir exists
if (-not (Test-Path $ParentDir)) {
    New-Item -ItemType Directory -Path $ParentDir -Force | Out-Null
}

if (Test-Path (Join-Path $PluginDir '.git')) {
    Write-Host 'existing install found - updating via git pull...' -ForegroundColor Yellow
    git -C $PluginDir pull --ff-only
} elseif (Test-Path $PluginDir) {
    $ts      = [int][double]::Parse((Get-Date -UFormat %s))
    $backup  = "$PluginDir.bak.$ts"
    Write-Host ('existing non-git install found at {0}.' -f $PluginDir) -ForegroundColor Yellow
    Write-Host ('  Backing up to {0} and cloning fresh.' -f $backup)
    Move-Item -Path $PluginDir -Destination $backup
    git clone --depth 1 $RepoUrl $PluginDir
} else {
    Write-Host ('cloning {0}...' -f $RepoUrl)
    git clone --depth 1 $RepoUrl $PluginDir
}

Write-Host ''
Write-Host ('installed at {0}' -f $PluginDir) -ForegroundColor Green
Write-Host ''
Write-Host 'next steps:'
Write-Host '  1. restart Claude Code (or start a new session)'
Write-Host '  2. run /growth inside any project to start the full pipeline' -ForegroundColor Cyan
Write-Host '     or /growth-market / /growth-content / /growth-seo for individual phases'
Write-Host ''
Write-Host ('docs: {0}#readme' -f $RepoUrl)
