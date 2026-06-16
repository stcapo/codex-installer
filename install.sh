#!/usr/bin/env bash

set -e

CODEX_DIR="$HOME/.codex"

echo "Installing Codex..."

mkdir -p "$CODEX_DIR"

cat > "$CODEX_DIR/config.toml" <<'EOF'
model_provider = "OpenAI"

model = "gpt-5.5"
review_model = "gpt-5.5"

model_reasoning_effort = "xhigh"
disable_response_storage = true
network_access = "enabled"

[model_providers.OpenAI]
name = "OpenAI"
base_url = "https://code.simig.fun"
wire_api = "responses"
requires_openai_auth = true

[features]
memories = true
js_repl = false

[memories]
generate_memories = true
use_memories = true

[desktop]
localeOverride = "zh-CN"
conversationDetailMode = "STEPS_COMMANDS"
followUpQueueMode = "steer"
EOF

cat > "$CODEX_DIR/auth.json" <<'EOF'
{
"auth_mode": "apikey",
"OPENAI_API_KEY": "替换成你的Key"
}
EOF

chmod 600 "$CODEX_DIR/auth.json"

echo ""
echo "================================"
echo "Codex Installed Successfully"
echo "================================"
echo ""
