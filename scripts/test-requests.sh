#!/usr/bin/env bash
# Evidence script for Lab 17. Run it while the gateway is running and screenshot the output.
set -uo pipefail
cd "$(dirname "$0")/.."
set -a; . ./.env; set +a
GW=http://localhost:4000
chat() { # key model prompt
  curl -s -w '  [HTTP %{http_code}]\n' "$GW/v1/chat/completions" \
    -H "Authorization: Bearer $1" -H 'content-type: application/json' \
    -d "{\"model\":\"$2\",\"messages\":[{\"role\":\"user\",\"content\":\"$3\"}],\"max_tokens\":300}"
}
echo "== 1. No key (expect 401)";            chat "" fast "hello"
echo "== 2. Wrong key (expect 401)";         chat "not-a-real-key" fast "hello"
echo "== 3. Models the Pi key can see";      curl -s "$GW/v1/models" -H "Authorization: Bearer $AGW_PI_KEY"; echo
echo "== 4. fast model (expect 200)";        chat "$AGW_PI_KEY" fast "In one sentence, what is a firewall?"
echo "== 5. smart model (expect 200)";       chat "$AGW_CLAUDE_KEY" smart "In one sentence, what is a zero-day?"
echo "== 6. PII masking (look for <CREDIT_CARD>, <SSN>, <EMAIL_ADDRESS>, <PHONE_NUMBER>)"
chat "$AGW_PI_KEY" fast "Repeat this back exactly: card 4111 1111 1111 1111, SSN 123-45-6789, email jane.doe@example.com, phone (416) 555-0199"
echo "== 7. MCP-only key on the LLM API (expect 401: keys are scoped per endpoint)"
chat "$AGW_MCP_KEY" fast "hello"
