# Jarvis Copilot v1.6.0 — Release Notes

> **Global Terminal AI Copilot with Security Monitoring**
> One command. Any OS. Five AI backends.

---

## 🚀 Single-Command Installation

### macOS / Linux
```bash
curl -fsSL https://raw.githubusercontent.com/drona-jarvis-org/jarvis-copilot-releases/main/release/install.sh | bash
```

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/drona-jarvis-org/jarvis-copilot-releases/main/release/install.ps1 | iex
```

### PyPI
```bash
pip install jarvis-copilot
```

### Verify installation
```bash
jarvis --version
```

---

## 🆕 What's New in v1.6.0

### Three unified AI backends (new: LiteLLM + Bedrock)
Jarvis now ships with **five AI backends** — the new additions mirror the architecture from Jarvis Graphify, bringing the same battle-tested LLM routing to your terminal assistant.

| Backend | When to use | Business impact |
|---------|------------|-----------------|
| **Ollama** | Local inference, zero data egress | Air-gapped environments, on-prem compliance |
| **LiteLLM** | Any OpenAI-compatible API | Single config for 100+ cloud models; drop-in swap |
| **Bedrock** | AWS-managed foundation models | SOC 2 / enterprise workloads, IAM-native auth |
| **Gemini** | Google Cloud models | Multimodal (image) queries, Google Workspace orgs |
| **Local HF** | Hugging Face models on-device | Custom fine-tuned models, research |

### UEBA + threat monitoring suite (v1.5.4+)
The `--monitor all` flag now runs four monitors simultaneously:
- **File monitor** — ransomware, encryption, mass-deletion
- **Exfil monitor** — data exfiltration, malicious processes
- **UEBA monitor** — behavioral baseline + anomaly detection
- **Process trust scorer** — scores every process for trustworthiness

### Intent Guard — AI command alignment
Every shell command Jarvis generates is validated against your original intent before execution. Commands that diverge from the user's query are blocked and logged.

---

## 📦 Features

### AI Query — one-shot and interactive
```bash
jarvis "what is my disk usage?"
jarvis "show all docker containers"
jarvis "who is connected to my network?"
jarvis                              # Interactive REPL
```
Jarvis uses an **agentic loop** (up to 10 iterations): it picks the right shell command, runs it, feeds output back to itself, and synthesizes a plain-English answer — all automatically.

**Business impact**: Replaces repetitive terminal muscle-memory with natural-language intent. Reduces time-to-answer for sysadmin and DevOps tasks by 60–80%.

### Multi-modal queries (Gemini)
```bash
jarvis -img screenshot.png "what error is shown?"
jarvis -img architecture.png -m gemini "explain this diagram"
```
**Business impact**: Incident response teams can drop a screenshot into the terminal and get an instant triage without switching contexts.

### Voice mode
```bash
jarvis -v
# Say: "Jarvis, what is my CPU usage?"
# Say: "Jarvis, stop"
```
**Business impact**: Hands-free operation for operators who need to keep their hands on hardware, ideal for data-center floor work or accessibility needs.

### Security monitoring (`--monitor all`)
```bash
jarvis --monitor all                    # Full threat suite
jarvis -monitor network                 # Legacy: network monitor
jarvis -monitor process                 # Legacy: process monitor
```
**Business impact**: Replaces expensive commercial EDR solutions for SMBs. Detects ransomware in under 2 seconds on typical workloads.

### Folder security scan
```bash
jarvis -scan -f ~/projects -m ollama
jarvis -scan -f /etc -m gemini
```
Detects: hardcoded API keys, passwords, PII, AWS credentials, database connection strings, private keys, OAuth tokens.

**Business impact**: Pre-commit secret scanning without paying for a SaaS product. Catches credentials before they hit version control.

### Intent Guard (command alignment)
Every shell command is validated semantically — Jarvis checks that the command actually matches what the user asked before running it. Set `JARVIS_SKIP_INTENT_LLM=1` to use heuristic-only mode (faster, no Ollama call).

**Business impact**: Prevents AI hallucinations from executing dangerous commands (e.g. `rm -rf` when asked about disk space).

---

## ⚙️ Configuration

### Interactive setup
```bash
jarvis configure -m ollama --ollama-model-name qwen3.5:4b --set-default
jarvis configure -m ollama --ollama-url http://10.0.0.5:11434 --ollama-model-name llama3.3:70b
jarvis configure -m litellm --litellm-url http://localhost:8000 --litellm-model gpt-4o --set-default
jarvis configure -m litellm --litellm-url https://openrouter.ai/api/v1 --litellm-api-key-env OPENROUTER_API_KEY
jarvis configure -m bedrock --bedrock-region us-east-1 --bedrock-model-id anthropic.claude-3-5-haiku-20241022-v1:0
jarvis configure -m gemini --api-key <YOUR_KEY> --set-default
jarvis configure -local --modelname Qwen/Qwen2.5-3B-Instruct --set-default
```

### Config file — `~/.jarvis/config.json`
All settings persist to this JSON file. Edit it directly or use `jarvis configure`.

```json
{
  "default_model": "ollama",

  "ollama_model_name": "qwen3.5:4b",
  "ollama_base_url": "http://localhost:11434",

  "litellm_base_url": "http://localhost:8000",
  "litellm_model": "gpt-4o",
  "litellm_api_key": "",
  "litellm_api_key_env": "LITELLM_API_KEY",

  "bedrock_region": "us-east-1",
  "bedrock_model_id": "anthropic.claude-3-5-haiku-20241022-v1:0",
  "bedrock_aws_access_key_id": "",
  "bedrock_aws_secret_access_key": "",
  "bedrock_aws_session_token": "",

  "gemini_api_key": "",
  "gemini_model_name": "gemini-2.5-flash"
}
```

### Environment variables — full reference

| Variable | Purpose | Default |
|----------|---------|---------|
| `LITELLM_API_KEY` | API key for LiteLLM endpoint | — |
| `OPENROUTER_API_KEY` | OpenRouter API key (set via `--litellm-api-key-env`) | — |
| `AWS_ACCESS_KEY_ID` | AWS access key for Bedrock | — |
| `AWS_SECRET_ACCESS_KEY` | AWS secret key for Bedrock | — |
| `AWS_SESSION_TOKEN` | STS session token for Bedrock | — |
| `AWS_DEFAULT_REGION` | AWS region override | `us-east-1` |
| `JARVIS_SKIP_INTENT_LLM` | `1` = heuristic-only Intent Guard (faster) | `0` |
| `JARVIS_LOG_INTENT_ALLOW` | `1` = log every approved command | `0` |
| `JARVIS_INSTALL_DIR` | Override install path in `install.sh` | `/usr/local/bin` |

---

## 💻 All Commands

### Query commands
```bash
jarvis "natural language question"          # One-shot query
jarvis -m ollama "question"                 # Force Ollama backend
jarvis -m litellm "question"                # Force LiteLLM backend
jarvis -m bedrock "question"                # Force Bedrock backend
jarvis -m gemini -img photo.png "question"  # Gemini with image
jarvis -v                                   # Voice mode
jarvis                                      # Interactive REPL
```

### Configure commands
```bash
jarvis configure -m ollama --ollama-model-name <model> [--ollama-url <url>] [--set-default]
jarvis configure -m litellm --litellm-url <url> --litellm-model <model> [--litellm-api-key <key>] [--litellm-api-key-env <VAR>] [--set-default]
jarvis configure -m bedrock [--bedrock-region <region>] [--bedrock-model-id <id>] [--bedrock-access-key <key>] [--bedrock-secret-key <secret>] [--set-default]
jarvis configure -m gemini --api-key <key> [--set-default]
jarvis configure -local --modelname <hf-id> [--set-default]
```

### Monitor commands
```bash
jarvis --monitor all                        # Full threat suite (UEBA + 4 monitors)
jarvis --monitor all -m ollama              # Use Ollama for AI analysis
jarvis -monitor network                     # Legacy network monitor
jarvis -monitor process                     # Legacy process monitor
```

### Security scan commands
```bash
jarvis -scan -f <folder_path> -m gemini
jarvis -scan -f <folder_path> -m ollama
```

### Flags
```bash
-m, --model <name>       AI backend: gemini | ollama | litellm | bedrock | local
-v, --voice              Voice mode
-img, --image <path>     Image file to include with query
-scan                    Security scan mode
-f, --folder <path>      Folder for security scan
--monitor <type>         Monitor: all | network | process
--intent-guard [FOLDER]  Protect folder with Intent Guard
--os-lock                Enable OS-level file locks (Intent Guard)
--trace-access           Log file access under guarded folder
--version                Show version
```

---

## 🔌 LiteLLM — Supported endpoints

LiteLLM mode works with **any OpenAI-compatible API**:

| Provider | base_url | Notes |
|----------|---------|-------|
| LiteLLM proxy | `http://localhost:8000` | Self-hosted, 100+ models |
| OpenRouter | `https://openrouter.ai/api/v1` | 200+ models, one API key |
| vLLM | `http://localhost:8001` | Self-hosted high-throughput |
| Groq | `https://api.groq.com/openai/v1` | Ultra-fast inference |
| Azure OpenAI | `https://<resource>.openai.azure.com/openai` | Enterprise Azure |
| Together AI | `https://api.together.xyz/v1` | Open-source models |
| OpenAI | `https://api.openai.com/v1` | GPT-4o, GPT-4 Turbo |

---

## 🏢 AWS Bedrock — Supported models

```bash
# Anthropic Claude
anthropic.claude-3-5-haiku-20241022-v1:0
anthropic.claude-3-5-sonnet-20241022-v2:0

# Meta Llama
meta.llama3-3-70b-instruct-v1:0

# Mistral
mistral.mistral-large-2402-v1:0

# Amazon Titan
amazon.titan-text-premier-v1:0

# Cohere
cohere.command-r-plus-v1:0
```

Credential resolution order: explicit config → env vars → `~/.aws/credentials` → IAM role (EC2/ECS/Lambda — no keys needed).

---

## 🐳 Ollama — Recommended models

```bash
ollama pull qwen3.5:4b        # Recommended: fast, good reasoning
ollama pull llama3.3:70b      # Powerful, needs 48 GB RAM
ollama pull mistral:7b        # Compact, production-grade
ollama pull phi4:14b          # Microsoft, strong coding
ollama pull gemma2:9b         # Google, well-rounded
ollama pull deepseek-r1:8b    # Strong reasoning
```

Jarvis auto-starts `ollama serve` if it's not running and pulls the configured model if missing.

---

## 🔐 Security Notes

- Config file is stored at `~/.jarvis/config.json` — protect it with `chmod 600 ~/.jarvis/config.json`
- API keys in config are stored in plaintext; prefer `--litellm-api-key-env` to load from environment
- AWS credentials follow boto3's standard chain — prefer IAM roles over explicit keys
- Intent Guard logs are written to stdout; redirect to a SIEM with `jarvis --monitor all >> /var/log/jarvis.log 2>&1`
- Gemini queries are sent to Google Cloud — do not use for sensitive data in regulated environments

---

## 📋 Changelog

### v1.6.0 (2025-05-24)
- **Added**: LiteLLM provider — any OpenAI-compatible API as an AI backend
- **Added**: AWS Bedrock provider — Claude, Llama, Mistral, Titan via Bedrock Converse API
- **Added**: `jarvis configure -m litellm` with `--litellm-url`, `--litellm-model`, `--litellm-api-key`, `--litellm-api-key-env`
- **Added**: `jarvis configure -m bedrock` with `--bedrock-region`, `--bedrock-model-id`, `--bedrock-access-key`, `--bedrock-secret-key`
- **Added**: `pyproject.toml` for modern Python packaging
- **Added**: Single-command installers for macOS, Linux, Windows
- **Added**: GitHub Actions CI/CD for PyInstaller cross-platform binaries
- **Added**: `LITELLM_API_KEY`, `AWS_DEFAULT_REGION` env var support
- **Improved**: `print_header()` shows full model info for LiteLLM/Bedrock
- **Improved**: `--monitor all` supports all 5 backends for AI enrichment

### v1.5.4
- Added UEBA behavioral baseline and anomaly detection
- Added `--monitor all` orchestrator (file + exfil + UEBA + trust scorer)
- Added macOS process allowlists to reduce false positives
- Added persistent baseline storage for UEBA

### v1.5.3
- Added Ollama provider with auto-start and model pull
- Added Intent Guard semantic command alignment
- Added sensitive manifest detection
- Improved agentic loop to 10 iterations

### v1.5.2
- Added local HuggingFace model provider
- Added voice mode with wake-word detection
- Added folder security scan for credentials / PII

### v1.5.0
- Initial release with Gemini AI backend
- Network and process monitors
- Interactive REPL mode

---

## 🆘 Support

- **Issues**: https://github.com/drona-jarvis-org/jarvis-copilot-releases/issues
- **Discussions**: https://github.com/drona-jarvis-org/jarvis-copilot-releases/discussions

---

*Built with ❤️ — Jarvis Team*
