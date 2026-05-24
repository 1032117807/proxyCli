# Client Configuration

## Generic OpenAI-Compatible Clients

Use this for Cline, Roo Code, Cursor, Continue, Cherry Studio, Open WebUI, and most IDE extensions that support custom OpenAI-compatible endpoints.

- Base URL: `http://127.0.0.1:8317/v1`
- API Key: the value in `config.yaml` -> `api-keys`
- Model: choose one returned by `/v1/models`

## Claude Code

PowerShell:

```powershell
$env:ANTHROPIC_BASE_URL = "http://127.0.0.1:8317"
$env:ANTHROPIC_AUTH_TOKEN = "change-me-proxy-key"
$env:ANTHROPIC_DEFAULT_OPUS_MODEL = "claude-opus-4-6"
$env:ANTHROPIC_DEFAULT_SONNET_MODEL = "gemini-2.5-pro"
$env:ANTHROPIC_DEFAULT_HAIKU_MODEL = "qwen3-coder-flash"
claude
```

macOS / Linux:

```bash
export ANTHROPIC_BASE_URL=http://127.0.0.1:8317
export ANTHROPIC_AUTH_TOKEN=change-me-proxy-key
export ANTHROPIC_DEFAULT_OPUS_MODEL=claude-opus-4-6
export ANTHROPIC_DEFAULT_SONNET_MODEL=gemini-2.5-pro
export ANTHROPIC_DEFAULT_HAIKU_MODEL=qwen3-coder-flash
claude
```

## Cline / Roo Code

- Provider: `OpenAI Compatible`
- Base URL: `http://127.0.0.1:8317/v1`
- API Key: `change-me-proxy-key`
- Model: any model returned by `scripts/status.ps1`

## Cursor

- OpenAI API Base URL: `http://127.0.0.1:8317/v1`
- OpenAI API Key: `change-me-proxy-key`
- Model: any model returned by `/v1/models`

## Cherry Studio

- Provider type: `OpenAI-Response` or OpenAI-compatible provider
- API address: `http://127.0.0.1:8317`
- API key: `change-me-proxy-key`
- Then load remote model list.

## Continue

Example `config.json` entry:

```json
{
  "models": [
    {
      "title": "Unified Proxy",
      "provider": "openai",
      "model": "gemini-2.5-pro",
      "apiBase": "http://127.0.0.1:8317/v1",
      "apiKey": "change-me-proxy-key"
    }
  ]
}
```
