# Install the requirements and link every skill into .claude/skills so Claude Code finds them (PowerShell 5.1 or later).
# Usage: astra\setup.ps1 [-Api]     (-Api also installs the anthropic package for astra/agent.py)
param([switch]$Api)
$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Set-Location $Root

$Py = Get-Command python -ErrorAction SilentlyContinue
if (-not $Py) { Write-Host 'python was not found on PATH.'; exit 1 }

$Req = @('-r', 'strategies/requirements.txt', '-r', 'bots/requirements.txt')
if ($Api) { $Req += @('-r', 'astra/requirements.txt') }
& python -m pip install @Req
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Claude Code reads one folder per skill: .claude/skills/<name>/SKILL.md
$SkillsDir = Join-Path $Root '.claude/skills'
New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null
$Made = 0; $Ok = 0
foreach ($Group in @('skills', 'strategies', 'bots')) {
    foreach ($D in Get-ChildItem -LiteralPath (Join-Path $Root $Group) -Directory) {
        if (-not (Test-Path -LiteralPath (Join-Path $D.FullName 'SKILL.md'))) { continue }
        $Path = Join-Path $SkillsDir $D.Name
        $Item = Get-Item -LiteralPath $Path -Force -ErrorAction SilentlyContinue
        if ($Item) {
            if ($Item.Attributes -band [System.IO.FileAttributes]::ReparsePoint) { $Ok++; continue }
            Write-Host ".claude/skills/$($D.Name) exists and is not a link. Move it away and run this again."
            exit 1
        }
        New-Item -ItemType Junction -Path $Path -Target $D.FullName | Out-Null
        $Made++
    }
}
Write-Host "skill links in .claude/skills: $Made made, $Ok already there"

if (Get-Command claude -ErrorAction SilentlyContinue) {
    Write-Host 'claude found.'
} else {
    Write-Host 'claude is not on PATH. Install Claude Code with one of:'
    Write-Host '  irm https://claude.ai/install.ps1 | iex'
    Write-Host '  npm install -g @anthropic-ai/claude-code'
}
