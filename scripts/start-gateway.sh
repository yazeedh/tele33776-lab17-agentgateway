#!/usr/bin/env bash
# Start agentgateway with secrets loaded from .env (which is git-ignored).
set -euo pipefail
cd "$(dirname "$0")/.."
if [ ! -f .env ]; then echo "Create .env from .env.example first"; exit 1; fi
set -a; . ./.env; set +a
: "${GITHUB_MCP_PAT:?set GITHUB_MCP_PAT in .env}"
: "${SESSION_KEY:?set SESSION_KEY in .env (openssl rand -hex 32)}"
mkdir -p data logs
agentgateway -f config.yaml 2>&1 | tee -a logs/agentgateway.log
