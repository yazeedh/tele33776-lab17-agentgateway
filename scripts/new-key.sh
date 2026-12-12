#!/usr/bin/env bash
# Generate a random virtual key and print it with its sha256 hash.
# Usage: scripts/new-key.sh claude-code
# Put ONLY the hash line in config.yaml (keyHash). Put the raw key in your local .env file.
set -euo pipefail
name="${1:-key}"
key="agw_${name}_$(openssl rand -hex 16)"
if command -v sha256sum >/dev/null 2>&1; then
  hash=$(printf %s "$key" | sha256sum | cut -d' ' -f1)
else
  hash=$(printf %s "$key" | shasum -a 256 | cut -d' ' -f1)
fi
echo "raw key (goes in .env, never commit): $key"
echo "keyHash (goes in config.yaml):        sha256:$hash"
