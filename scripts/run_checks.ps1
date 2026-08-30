$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot

Write-Host "Running QuantRegimeTracer backend tests..." -ForegroundColor Cyan
Push-Location "$Root\backend"
$env:PYTHONPATH = "."
python -m pytest -q
if ($LASTEXITCODE -ne 0) { Pop-Location; exit $LASTEXITCODE }

Write-Host "Running backend smoke test..." -ForegroundColor Cyan
python scripts/smoke_test.py
if ($LASTEXITCODE -ne 0) { Pop-Location; exit $LASTEXITCODE }
Pop-Location

Write-Host "Running frontend checks..." -ForegroundColor Cyan
Push-Location "$Root\frontend"
npm run doctor
if ($LASTEXITCODE -ne 0) { Pop-Location; exit $LASTEXITCODE }
npm run typecheck
if ($LASTEXITCODE -ne 0) { Pop-Location; exit $LASTEXITCODE }
npm run build
if ($LASTEXITCODE -ne 0) { Pop-Location; exit $LASTEXITCODE }
npm run smoke
if ($LASTEXITCODE -ne 0) { Pop-Location; exit $LASTEXITCODE }
Pop-Location

Write-Host "Full check passed." -ForegroundColor Green
