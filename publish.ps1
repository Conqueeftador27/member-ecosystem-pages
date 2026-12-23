# Rebuilds the Member Ecosystem demo and updates index.html in this deployment repo.
$ErrorActionPreference = 'Stop'

$source = Join-Path (Split-Path $PSScriptRoot -Parent) 'loft-coop-erp\member-ecosystem-demo'
if (-not (Test-Path $source)) { throw "Source project not found: $source" }

Push-Location $source
try {
    & ..\node_modules\.bin\vite.cmd build
    if ($LASTEXITCODE -ne 0) { throw 'Vite build failed.' }

    node scripts\make-standalone.mjs
    if ($LASTEXITCODE -ne 0) { throw 'Single-file generation failed.' }

    Copy-Item (Join-Path $source 'standalone\index.html') (Join-Path $PSScriptRoot 'index.html') -Force
    Write-Host ''
    Write-Host 'index.html updated. Review it, then publish:' -ForegroundColor Green
    Write-Host '  git add index.html'
    Write-Host '  git commit -m "Update demo build"'
    Write-Host '  git push'
}
finally {
    Pop-Location
}
