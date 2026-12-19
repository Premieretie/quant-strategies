# Interactive Astra desk in Claude Code (PowerShell 5.1 or later).
# $env:ASTRA_EFFORT = low | medium | high | xhigh (default) | max
# $env:ASTRA_MODEL  = Claude model (default claude-opus-5-5)
$ErrorActionPreference = 'Stop'
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Set-Location $Root

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Host 'claude is not installed. Install Claude Code with one of:'
    Write-Host '  irm https://claude.ai/install.ps1 | iex'
    Write-Host '  npm install -g @anthropic-ai/claude-code'
    exit 1
}

$Effort = $env:ASTRA_EFFORT
if (-not $Effort) { $Effort = 'xhigh' }
if (@('low', 'medium', 'high', 'xhigh', 'max') -notcontains $Effort) {
    Write-Host "ASTRA_EFFORT must be low, medium, high, xhigh or max (got '$Effort')."
    exit 1
}
$Model = $env:ASTRA_MODEL
if (-not $Model) { $Model = 'claude-opus-5-5' }

& claude --model $Model --effort $Effort @args
exit $LASTEXITCODE
