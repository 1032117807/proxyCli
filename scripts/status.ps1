param(
  [string]$BaseUrl = "http://127.0.0.1:8317",
  [string]$ApiKey = "change-me-proxy-key"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

Push-Location $root
try {
  docker compose ps
  Write-Host ""
  Write-Host "Models:"
  curl.exe "$BaseUrl/v1/models" -H "Authorization: Bearer $ApiKey"
} finally {
  Pop-Location
}
