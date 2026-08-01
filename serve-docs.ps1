[CmdletBinding()]
param(
    [ValidateRange(1, 65535)]
    [int]$Port = 8000
)

$ErrorActionPreference = "Stop"
$DocsRoot = $PSScriptRoot
$VenvPython = Join-Path $DocsRoot ".venv\Scripts\python.exe"

if (-not (Test-Path -LiteralPath $VenvPython)) {
    throw "문서 도구가 없습니다. 먼저 .\install-docs.ps1 를 실행하세요."
}

Push-Location $DocsRoot
try {
    & $VenvPython -m mkdocs serve --config-file mkdocs.yml --dev-addr "127.0.0.1:$Port"
}
finally {
    Pop-Location
}
