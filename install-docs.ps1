[CmdletBinding()]
param(
    [string]$Python = "python"
)

$ErrorActionPreference = "Stop"
$DocsRoot = $PSScriptRoot
$VenvPython = Join-Path $DocsRoot ".venv\Scripts\python.exe"

if (-not (Test-Path -LiteralPath $VenvPython)) {
    Write-Host "Creating documentation virtual environment..."
    & $Python -m venv (Join-Path $DocsRoot ".venv")
}

& $VenvPython -m pip install --upgrade pip
& $VenvPython -m pip install --requirement (Join-Path $DocsRoot "requirements.txt")

Write-Host "Documentation tools are ready: $VenvPython"
