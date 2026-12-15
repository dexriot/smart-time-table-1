#!/usr/bin/env bash
# Mac / Linux: starts the planner with your OpenAI key (internet needed)
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Node.js is not installed. Get it from https://nodejs.org"; exit 1; }
[ -d node_modules/xlsx ] || { echo "Installing Excel support (one time only)..."; npm install || { echo "npm install failed. Check your internet connection."; exit 1; }; }
[ -n "$OPENAI_API_KEY" ] || [ -f openai.key ] || [ -f openai.key.txt ] || { echo "No API key found. Create a file named openai.key next to server.js and paste your OpenAI key into it."; exit 1; }
( sleep 2; (command -v open >/dev/null && open http://localhost:3000) || (command -v xdg-open >/dev/null && xdg-open http://localhost:3000) ) >/dev/null 2>&1 &
node server.js
