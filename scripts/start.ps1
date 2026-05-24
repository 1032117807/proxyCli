param(
  [switch]$Build
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

New-Item -ItemType Directory -Force `
  -Path (Join-Path $root "auths"), (Join-Path $root "logs") |
  Out-Null

if (-not (Test-Path (Join-Path $root ".env"))) {
  Copy-Item (Join-Path $root ".env.example") (Join-Path $root ".env")
}

$args = @("compose", "up", "-d")
if ($Build) {
  $args += "--build"
}

Push-Location $root
try {
  docker @args
  Write-Host "CLIProxyAPI is starting at http://127.0.0.1:8317"
  Write-Host "Management UI: http://127.0.0.1:8317/management.html"
} finally {
  Pop-Location
}
