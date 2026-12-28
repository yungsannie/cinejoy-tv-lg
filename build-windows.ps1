$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Out = Join-Path $Root 'output'
New-Item -ItemType Directory -Force -Path $Out | Out-Null
if (-not (Get-Command ares-package -ErrorAction SilentlyContinue)) {
  throw 'ares-package was not found. Install LG webOS TV SDK/CLI and reopen PowerShell.'
}
Push-Location $Root
try {
  ares-package --no-minify -o $Out (Join-Path $Root 'app')
  if ($LASTEXITCODE -ne 0) { throw "ares-package failed with exit code $LASTEXITCODE" }
  Get-ChildItem $Out -Filter '*.ipk' | Format-Table Name,Length
} finally { Pop-Location }
