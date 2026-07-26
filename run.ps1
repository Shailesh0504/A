# Quick launcher — usage: .\run.ps1          (text)
#                        .\run.ps1 -Voice   (speak + listen)
param(
    [switch]$Voice,
    [switch]$Speak,
    [string]$Command
)

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

$py = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"
if (-not (Test-Path $py)) {
    Write-Host "venv missing. Run:"
    Write-Host '  python -m venv .venv'
    Write-Host '  .\.venv\Scripts\python.exe -m pip install -e ".[voice]"'
    exit 1
}

$argsList = @("-m", "jarvis")
if ($Voice) { $argsList += "--voice" }
if ($Speak) { $argsList += "--speak" }
if ($Command) { $argsList += @("-c", $Command) }

& $py @argsList
