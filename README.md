# AI Tools Unified Proxy

基于 CLIProxyAPI 的统一 AI 编程工具代理部署包。启动后只需要一个 Base URL 和一个代理密钥，就可以让 Claude Code、Codex、Cursor、Cline、Roo Code、Continue、Cherry Studio 等工具共用同一批 Claude / Gemini / Qwen / Codex / Kimi / OpenAI 兼容中转账号。

## 目录

- `config.yaml`：CLIProxyAPI 主配置，默认端口 `8317`
- `docker-compose.yml`：Docker 部署
- `.env.example`：可选远程存储环境变量模板
- `scripts/start.ps1`：启动服务
- `scripts/stop.ps1`：停止服务
- `scripts/status.ps1`：查看状态和模型列表
- `scripts/login.ps1`：按提供商执行 OAuth 登录
- `clients/windows-env.ps1`：Windows 客户端环境变量示例
- `clients/client-config.md`：常见 AI 编程工具接入说明

## 1. 修改代理密钥

打开 `config.yaml`，把下面两个值改掉：

```yaml
api-keys:
  - "change-me-proxy-key"

remote-management:
  secret-key: "change-me-management-secret"
```

`api-keys` 是客户端连接本代理时用的密码，不是任何 AI 服务商的 API Key。

## 2. 启动

```powershell
.\scripts\start.ps1
```

默认监听：

- API：`http://127.0.0.1:8317`
- 管理面板：`http://127.0.0.1:8317/management.html`

## 3. 登录账号

免费优先建议先登录 Qwen：

```powershell
.\scripts\login.ps1 qwen
```

常用提供商：

```powershell
.\scripts\login.ps1 qwen
.\scripts\login.ps1 claude
.\scripts\login.ps1 codex
.\scripts\login.ps1 kimi
.\scripts\login.ps1 gemini -ProjectId "your-gcp-project-id"
.\scripts\login.ps1 iflow
.\scripts\login.ps1 antigravity
```

登录多个账号时重复执行即可，CLIProxyAPI 会自动轮询。

## 4. 验证模型列表

```powershell
.\scripts\status.ps1
```

也可以直接：

```powershell
curl.exe http://127.0.0.1:8317/v1/models -H "Authorization: Bearer change-me-proxy-key"
```

## 5. 接入客户端

见 [clients/client-config.md](clients/client-config.md)。

最常用的 OpenAI 兼容配置：

- Base URL：`http://127.0.0.1:8317/v1`
- API Key：`config.yaml` 里的 `api-keys`

Claude Code 使用：

- `ANTHROPIC_BASE_URL=http://127.0.0.1:8317`
- `ANTHROPIC_AUTH_TOKEN=config.yaml 里的 api-keys`

## 6. API Key / 中转接入

除了 OAuth 登录，也可以在 `config.yaml` 里填官方 API 或中转服务，例如 OpenRouter：

```yaml
openai-compatibility:
  - name: "openrouter"
    base-url: "https://openrouter.ai/api/v1"
    api-key-entries:
      - api-key: "sk-or-v1-..."
    models:
      - name: "moonshotai/kimi-k2:free"
        alias: "kimi-k2"
```

为了避免误提交密钥，真实密钥只建议放本地，不要提交到 Git。

## 7. 远程服务器

把整个目录复制到服务器，执行：

```bash
docker compose up -d
```

OAuth 回调端口已经在 `docker-compose.yml` 中暴露：

- Gemini：`8085`
- Codex：`1455`
- Claude：`54545`
- Antigravity：`51121`
- iFlow：`11451`

服务器无浏览器时，使用 `-NoBrowser` 登录并建立 SSH 隧道，例如 Gemini：

```powershell
.\scripts\login.ps1 gemini -ProjectId "your-gcp-project-id" -NoBrowser
ssh -L 8085:localhost:8085 user@server
```

然后在本地浏览器打开登录脚本输出的链接。
