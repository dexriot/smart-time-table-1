@echo off
setlocal
title GCET AI Timetable Planner (offline AI)
REM Windows launcher for the free offline AI (Ollama). No OpenAI key is used.
REM Run setup-model.bat once first.
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Get it from https://nodejs.org and try again.
  start "" https://nodejs.org/en/download
  pause
  exit /b 1
)

where ollama >nul 2>nul
if errorlevel 1 (
  echo Ollama is not installed. Run setup-model.bat first.
  pause
  exit /b 1
)

if not exist "node_modules\xlsx" (
  echo Installing Excel support - one time only, needs internet...
  call npm install
)

REM openai.key would override Ollama, so warn about it.
if exist "openai.key" echo NOTE: openai.key exists, so OpenAI will be used instead of Ollama. Rename or delete it for offline mode.
if exist "openai.key.txt" echo NOTE: openai.key.txt exists, so OpenAI will be used instead of Ollama. Rename or delete it for offline mode.

if "%PORT%"=="" set PORT=3000
set DEEPSEEK_BASE_URL=http://localhost:11434/v1
if "%DEEPSEEK_MODEL%"=="" set DEEPSEEK_MODEL=qwen2.5:7b

REM Make sure the Ollama background service is running.
curl -s http://localhost:11434/api/tags >nul 2>nul
if errorlevel 1 (
  echo Starting Ollama...
  start "" /min ollama serve
  timeout /t 4 /nobreak >nul
)

echo Starting the planner at http://localhost:%PORT%  ^(model %DEEPSEEK_MODEL%^)
start "" /min cmd /c "timeout /t 3 /nobreak >nul & start "" http://localhost:%PORT%"
node server.js
echo.
echo The planner has stopped.
pause
endlocal
