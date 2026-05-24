# 🤖 Jarvis Copilot — Releases

**Global Terminal AI Copilot with Security Monitoring**
One command. Any OS. Five AI backends: Ollama · LiteLLM · Bedrock · Gemini · Local HF

[![Release](https://img.shields.io/github/v/release/drona-jarvis-org/jarvis-copilot-releases)](https://github.com/drona-jarvis-org/jarvis-copilot-releases/releases/latest)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## 🚀 One-Command Installation

### macOS / Linux
```bash
curl -fsSL https://raw.githubusercontent.com/drona-jarvis-org/jarvis-copilot-releases/main/install.sh | bash
```

### Windows (PowerShell — run as user or admin)
```powershell
irm https://raw.githubusercontent.com/drona-jarvis-org/jarvis-copilot-releases/main/install.ps1 | iex
```

### Install a specific version
```bash
# macOS/Linux
VERSION=v1.6.0 bash <(curl -fsSL https://raw.githubusercontent.com/drona-jarvis-org/jarvis-copilot-releases/main/install.sh)

# Windows
$env:VERSION="v1.6.0"; irm https://raw.githubusercontent.com/drona-jarvis-org/jarvis-copilot-releases/main/install.ps1 | iex
```

---

## ⚡ Quick Start

```bash
# Configure your AI backend (pick one)
jarvis configure -m ollama --ollama-model-name qwen3.5:4b --set-default
jarvis configure -m litellm --litellm-url http://localhost:8000 --litellm-model gpt-4o --set-default
jarvis configure -m bedrock --bedrock-region us-east-1 --set-default
jarvis configure -m gemini --api-key <YOUR_GEMINI_KEY> --set-default

# Ask anything
jarvis "what is my disk usage?"
jarvis "show all running docker containers"
jarvis "who is connected to my network?"

# Full security monitoring
jarvis --monitor all
```

---

## 🧠 AI Backends

| Backend | Flag | Description |
|---------|------|-------------|
| **Ollama** | `-m ollama` | Local inference — zero data egress, auto-starts the server |
| **LiteLLM** | `-m litellm` | Any OpenAI-compatible API (OpenRouter, vLLM, Azure, Groq…) |
| **Bedrock** | `-m bedrock` | AWS-managed Claude, Llama, Mistral, Titan via Bedrock |
| **Gemini** | `-m gemini` | Google AI — supports image queries |
| **Local HF** | `-m local` | Custom HuggingFace model on-device |

---

## 🔧 Configure

```bash
# Ollama
jarvis configure -m ollama --ollama-model-name qwen3.5:4b --set-default
jarvis configure -m ollama --ollama-url http://10.0.0.5:11434 --ollama-model-name llama3.3:70b

# LiteLLM / OpenAI-compatible
jarvis configure -m litellm --litellm-url http://localhost:8000 --litellm-model gpt-4o
jarvis configure -m litellm --litellm-url https://openrouter.ai/api/v1 --litellm-api-key-env OPENROUTER_API_KEY

# AWS Bedrock
jarvis configure -m bedrock --bedrock-region us-east-1
jarvis configure -m bedrock --bedrock-model-id anthropic.claude-3-5-sonnet-20241022-v2:0 \
  --bedrock-access-key AKIA... --bedrock-secret-key wJal...

# Gemini
jarvis configure -m gemini --api-key <KEY> --set-default

# Local HuggingFace
jarvis configure -local --modelname Qwen/Qwen2.5-3B-Instruct --set-default
```

### Config file — `~/.jarvis/config.json`
```json
{
  "default_model": "ollama",
  "ollama_model_name": "qwen3.5:4b",
  "ollama_base_url": "http://localhost:11434",
  "litellm_base_url": "http://localhost:8000",
  "litellm_model": "gpt-4o",
  "litellm_api_key_env": "LITELLM_API_KEY",
  "bedrock_region": "us-east-1",
  "bedrock_model_id": "anthropic.claude-3-5-haiku-20241022-v1:0",
  "gemini_api_key": ""
}
```

### Environment variables
| Variable | Purpose |
|----------|---------|
| `LITELLM_API_KEY` | API key for LiteLLM endpoint |
| `AWS_ACCESS_KEY_ID` | AWS access key for Bedrock |
| `AWS_SECRET_ACCESS_KEY` | AWS secret key for Bedrock |
| `AWS_DEFAULT_REGION` | AWS region override |
| `JARVIS_SKIP_INTENT_LLM` | `1` = heuristic-only Intent Guard (faster) |
| `JARVIS_LOG_INTENT_ALLOW` | `1` = log every approved command |

---

## 📋 All Commands

```bash
# Query
jarvis "question"                           # One-shot
jarvis -m ollama "question"                 # Force Ollama
jarvis -m litellm "question"               # Force LiteLLM
jarvis -m bedrock "question"               # Force Bedrock
jarvis -m gemini -img photo.png "question" # Gemini + image
jarvis -v                                  # Voice mode
jarvis                                     # Interactive REPL

# Configure
jarvis configure -m ollama --ollama-model-name qwen3.5:4b --set-default
jarvis configure -m litellm --litellm-url <url> --litellm-model <model>
jarvis configure -m bedrock --bedrock-region us-east-1
jarvis configure -m gemini --api-key <key>

# Monitor
jarvis --monitor all                       # UEBA + 4 threat monitors
jarvis -monitor network                    # Legacy network monitor
jarvis -monitor process                    # Legacy process monitor

# Security scan
jarvis -scan -f ~/projects -m ollama       # Scan for secrets / PII
```

---

## 📦 Release Binaries

Each release includes pre-built binaries — no Python required:

| Platform | Binary |
|----------|--------|
| macOS Apple Silicon | `jarvis-macos-arm64` |
| macOS Intel | `jarvis-macos-x86_64` |
| Linux x86_64 | `jarvis-linux-x86_64` |
| Windows x86_64 | `jarvis-windows-x86_64.exe` |

Download from [Releases](https://github.com/drona-jarvis-org/jarvis-copilot-releases/releases).

---

## 🔐 Security Features

- **`--monitor all`** — UEBA behavioral baseline, ransomware detection, exfiltration monitoring, process trust scoring
- **Folder scan** — detects API keys, passwords, AWS credentials, PII, private keys in any directory
- **Intent Guard** — every shell command is semantically validated against your query before execution

---

## 📄 License

MIT

---

*[Release Notes](RELEASE_NOTES.md) · [Issues](https://github.com/drona-jarvis-org/jarvis-copilot-releases/issues)*
