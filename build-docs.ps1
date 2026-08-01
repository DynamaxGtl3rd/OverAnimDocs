[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$DocsRoot = $PSScriptRoot
$VenvPython = Join-Path $DocsRoot ".venv\Scripts\python.exe"
$SiteIndex = Join-Path $DocsRoot "site\index.html"

if (-not (Test-Path -LiteralPath $VenvPython)) {
    throw "문서 도구가 없습니다. 먼저 .\install-docs.ps1 를 실행하세요."
}

Push-Location $DocsRoot
try {
    & $VenvPython -m mkdocs build --config-file mkdocs.yml --strict --clean
}
finally {
    Pop-Location
}

if (-not (Test-Path -LiteralPath $SiteIndex)) {
    throw "MkDocs 빌드는 끝났지만 Documentation\\index.html 을 찾을 수 없습니다."
}

Write-Host "Built documentation site: $SiteIndex"
