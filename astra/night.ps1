# One headless night run of the Astra desk in Claude Code (PowerShell 5.1 or later).
# $env:ASTRA_EFFORT     = low | medium | high | xhigh (default) | max
# $env:ASTRA_MODEL      = Claude model (default claude-opus-5-5)
# $env:ASTRA_BUDGET_USD = optional spending cap for the run, in dollars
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

$Date = Get-Date -Format 'yyyy-MM-dd'
$Out = "out/astra/$Date"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

# dontAsk: headless, so anything not allowed in .claude/settings.json is refused instead of waiting for a human.
$ClaudeArgs = @('-p', '--model', $Model, '--effort', $Effort, '--permission-mode', 'dontAsk')
if ($env:ASTRA_BUDGET_USD) { $ClaudeArgs += @('--max-budget-usd', $env:ASTRA_BUDGET_USD) }

Write-Host "Astra night run $Date, $Model, effort $Effort. Output in $Out/"
$Prompt = "Today's date: $Date`n`n" + [System.IO.File]::ReadAllText((Join-Path $Root 'astra/night.md'))
$OutputEncoding = New-Object System.Text.UTF8Encoding($false)
$Prompt | & claude @ClaudeArgs | Tee-Object -FilePath "$Out/last_message.md"
exit $LASTEXITCODE
