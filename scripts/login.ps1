param(
  [Parameter(Mandatory = $true, Position = 0)]
  [ValidateSet("qwen", "gemini", "claude", "codex", "kimi", "iflow", "antigravity", "vertex")]
  [string]$Provider,

  [string]$ProjectId,
  [string]$VertexKeyPath,
  [switch]$NoBrowser,
  [int]$OAuthCallbackPort
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

$cliArgs = @()
if ($NoBrowser) {
  $cliArgs += "-no-browser"
}
if ($OAuthCallbackPort) {
  $cliArgs += @("-oauth-callback-port", "$OAuthCallbackPort")
}

switch ($Provider) {
  "qwen" {
    $cliArgs += "-qwen-login"
  }
  "gemini" {
    $cliArgs += "-login"
    if ($ProjectId) {
      $cliArgs += @("-project_id", $ProjectId)
    }
  }
  "claude" {
    $cliArgs += "-claude-login"
  }
  "codex" {
    $cliArgs += "-codex-login"
  }
  "kimi" {
    $cliArgs += "-kimi-login"
  }
  "iflow" {
    $cliArgs += "-iflow-login"
  }
  "antigravity" {
    $cliArgs += "-antigravity-login"
  }
  "vertex" {
    if (-not $VertexKeyPath) {
      throw "Vertex login requires -VertexKeyPath path\to\service-account.json"
    }
    $containerPath = "/tmp/vertex-key.json"
    docker compose cp $VertexKeyPath "cli-proxy-api:$containerPath"
    $cliArgs += @("-vertex-import", $containerPath)
  }
}

Push-Location $root
try {
  docker compose up -d
  docker compose exec cli-proxy-api /CLIProxyAPI/CLIProxyAPI @cliArgs
} finally {
  Pop-Location
}
