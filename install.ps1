$CodexDir = "$env.codex"

Write-Host ""
Write-Host "Installing Codex..."
Write-Host ""

New-Item -ItemType Directory -Force -Path $CodexDir | Out-Null

@'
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
'@ | Set-Content "$CodexDir\config.toml"

@'
{
"auth_mode": "apikey",
"OPENAI_API_KEY": "替换成你的Key"
}
'@ | Set-Content "$CodexDir\auth.json"

Write-Host ""
Write-Host "================================"
Write-Host "Codex Installed Successfully"
Write-Host "================================"
Write-Host ""
