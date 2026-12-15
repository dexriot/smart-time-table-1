#!/usr/bin/env bash
# One-time: downloads the offline AI model. Needs Ollama (https://ollama.com/download).
command -v ollama >/dev/null || { echo "Install Ollama first: https://ollama.com/download"; exit 1; }
M="${DEEPSEEK_MODEL:-qwen2.5:7b}"
echo "Downloading $M (several minutes)..."
ollama pull "$M" && echo "Done. Now run ./start-offline.sh"
