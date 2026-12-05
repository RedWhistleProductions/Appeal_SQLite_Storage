param(
    [Parameter(Mandatory=$true)][string]$Package,
    [string]$AppealHome = (Join-Path $env:ProgramFiles 'Appeal')
)
$ErrorActionPreference = 'Stop'
$Runtime = Join-Path $AppealHome 'Appeal.exe'
if (-not (Test-Path -LiteralPath $Runtime)) { throw "Appeal runtime not found: $Runtime" }
& $Runtime --install $Package
if ($LASTEXITCODE -ne 0) { throw 'Package installation failed; see the runtime message above.' }
