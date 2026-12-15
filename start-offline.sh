#!/usr/bin/env bash
# Mac / Linux: starts the planner with the free offline AI (Ollama). Run ./setup-model.sh once first.
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Node.js is not installed. Get it from https://nodejs.org"; exit 1; }
command -v ollama >/dev/null || { echo "Ollama is not installed. Run ./setup-model.sh first."; exit 1; }
[ -d node_modules/xlsx ] || { echo "Installing Excel support (one time only)..."; npm install; }
[ -f openai.key ] && echo "NOTE: openai.key exists, so OpenAI is used instead of Ollama. Delete it for offline mode."
export DEEPSEEK_BASE_URL=http://localhost:11434/v1
export DEEPSEEK_MODEL="${DEEPSEEK_MODEL:-qwen2.5:7b}"
curl -s http://localhost:11434/api/tags >/dev/null 2>&1 || { echo "Starting Ollama..."; (ollama serve >/dev/null 2>&1 &); sleep 4; }
( sleep 2; (command -v open >/dev/null && open http://localhost:${PORT:-3000}) || (command -v xdg-open >/dev/null && xdg-open http://localhost:${PORT:-3000}) ) >/dev/null 2>&1 &
node server.js
