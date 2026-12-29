# RetireMate local verification script (Windows PowerShell)
$ErrorActionPreference = 'Stop'

Write-Host '==> 1. Running flutter analyze...' -ForegroundColor Cyan
flutter analyze
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host '==> 2. Running flutter test --coverage...' -ForegroundColor Cyan
flutter test --coverage
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host '==> 3. Verifying >= 90% line coverage...' -ForegroundColor Cyan
dart run tool/check_coverage.dart 90.0
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host 'All verification gates passed.' -ForegroundColor Green
