#!/usr/bin/env bash
# Jarvis Copilot — one-command installer for macOS and Linux
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/dronaprod/jarvis_copilot/main/release/install.sh | bash
#   Or with a specific version:
#   VERSION=v1.6.0 bash install.sh

set -euo pipefail

REPO="drona-jarvis-org/jarvis-copilot-releases"
BINARY_NAME="jarvis"
INSTALL_DIR="${JARVIS_INSTALL_DIR:-/usr/local/bin}"
VERSION="${VERSION:-latest}"

# Detect platform
OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS" in
  Darwin)
    case "$ARCH" in
      arm64)  PLATFORM="macos-arm64" ;;
      x86_64) PLATFORM="macos-x86_64" ;;
      *)      echo "❌ Unsupported macOS arch: $ARCH"; exit 1 ;;
    esac
    ;;
  Linux)
    case "$ARCH" in
      x86_64) PLATFORM="linux-x86_64" ;;
      aarch64|arm64) PLATFORM="linux-arm64" ;;
      *)      echo "❌ Unsupported Linux arch: $ARCH"; exit 1 ;;
    esac
    ;;
  *)
    echo "❌ Unsupported OS: $OS — use install.ps1 on Windows"
    exit 1
    ;;
esac

echo "🤖 Jarvis Copilot installer"
echo "   Platform: $PLATFORM"

# Resolve version
if [ "$VERSION" = "latest" ]; then
  echo "   Fetching latest release..."
  VERSION=$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
    | grep '"tag_name"' | sed -E 's/.*"([^"]+)".*/\1/')
fi
echo "   Version:  $VERSION"

ASSET="${BINARY_NAME}-${PLATFORM}"
URL="https://github.com/${REPO}/releases/download/${VERSION}/${ASSET}"

echo ""
echo "⬇️  Downloading from: $URL"
TMP=$(mktemp)
if ! curl -fsSL -o "$TMP" "$URL"; then
  echo "❌ Download failed. Check the version tag and your network connection."
  rm -f "$TMP"
  exit 1
fi
chmod +x "$TMP"

# Install — try system-wide first, fall back to ~/.local/bin
if [ -w "$INSTALL_DIR" ] || sudo -n true 2>/dev/null; then
  sudo mv "$TMP" "${INSTALL_DIR}/${BINARY_NAME}"
  echo "✅ Installed to ${INSTALL_DIR}/${BINARY_NAME}"
else
  LOCAL_BIN="$HOME/.local/bin"
  mkdir -p "$LOCAL_BIN"
  mv "$TMP" "${LOCAL_BIN}/${BINARY_NAME}"
  echo "✅ Installed to ${LOCAL_BIN}/${BINARY_NAME}"
  # Detect shell and update PATH if needed
  SHELL_RC=""
  case "$SHELL" in
    */zsh)  SHELL_RC="$HOME/.zshrc" ;;
    */bash) SHELL_RC="$HOME/.bashrc" ;;
  esac
  if [ -n "$SHELL_RC" ] && ! grep -q "${LOCAL_BIN}" "$SHELL_RC" 2>/dev/null; then
    echo "export PATH=\"\$PATH:${LOCAL_BIN}\"" >> "$SHELL_RC"
    echo "   Added $LOCAL_BIN to PATH in $SHELL_RC"
    echo "   Run: source $SHELL_RC"
  fi
fi

echo ""
echo "🚀 Quick start:"
echo "   jarvis configure -m ollama --ollama-model-name qwen3.5:4b --set-default"
echo "   jarvis configure -m litellm --litellm-url http://localhost:8000 --litellm-model gpt-4o --set-default"
echo "   jarvis configure -m bedrock --bedrock-region us-east-1 --set-default"
echo "   jarvis \"what is my disk usage?\""
echo "   jarvis --monitor all"
echo ""
echo "📖 Docs: https://github.com/drona-jarvis-org/jarvis-copilot-releases"
