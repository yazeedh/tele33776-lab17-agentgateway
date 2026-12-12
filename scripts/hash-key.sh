#!/usr/bin/env bash
# Print the keyHash value for an existing key. Usage: scripts/hash-key.sh <raw-key>
set -euo pipefail
if command -v sha256sum >/dev/null 2>&1; then
  echo "sha256:$(printf %s "$1" | sha256sum | cut -d' ' -f1)"
else
  echo "sha256:$(printf %s "$1" | shasum -a 256 | cut -d' ' -f1)"
fi
