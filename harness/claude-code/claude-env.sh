# Source this file before running Claude Code:  source harness/claude-code/claude-env.sh
# It reads your raw key from .env so no secret is stored here.
set -a; . ./.env; set +a
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_AUTH_TOKEN="$AGW_CLAUDE_KEY"          # sent as Authorization: Bearer
export CLAUDE_CODE_ENABLE_GATEWAY_MODEL_DISCOVERY=1      # /model lists fast and smart from the gateway
export ANTHROPIC_MODEL="fast"                            # default model for new sessions
export ANTHROPIC_DEFAULT_HAIKU_MODEL="fast"              # background tasks use the small model
export CLAUDE_CODE_MAX_CONTEXT_TOKENS=32768              # match OLLAMA_CONTEXT_LENGTH
export ANTHROPIC_DEFAULT_SONNET_MODEL="smart"   # picker Sonnet row sends gateway model smart
