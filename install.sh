#!/bin/bash
# Instala o Claude Code CLI em um servidor Ubuntu/Debian.
# Roda diretamente na VPS (ex: via ssh root@host 'bash -s' < install.sh)
set -euo pipefail

NODE_MAJOR="lts"

log() { echo -e "\n==> $*"; }

if [ "$(id -u)" -ne 0 ]; then
  echo "Este script precisa ser executado como root (use sudo)." >&2
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive

if command -v node >/dev/null 2>&1; then
  log "Node.js já instalado: $(node -v)"
else
  log "Instalando Node.js (${NODE_MAJOR})..."
  curl -fsSL "https://deb.nodesource.com/setup_${NODE_MAJOR}.x" | bash -
  apt-get install -y nodejs
fi

log "Node: $(node -v) | npm: $(npm -v)"

log "Instalando Claude Code CLI..."
npm install -g --allow-scripts=@anthropic-ai/claude-code @anthropic-ai/claude-code

if ! command -v claude >/dev/null 2>&1; then
  echo "Falha: comando 'claude' não encontrado após instalação." >&2
  exit 1
fi

log "Instalação concluída: $(claude --version)"
echo "Rode 'claude' para autenticar e começar a usar."
