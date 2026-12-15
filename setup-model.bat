@echo off
setlocal
title Download the offline AI model
REM One-time setup for offline AI. Needs Ollama (https://ollama.com/download/windows) and about 5 GB of disk.
REM On a PC with 8 GB RAM use the smaller model: set DEEPSEEK_MODEL=qwen2.5:3b  (then run this file again)
cd /d "%~dp0"

where ollama >nul 2>nul
if errorlevel 1 (
  echo Ollama is not installed. Opening the download page...
  echo Install it, then double-click setup-model.bat again.
  start "" https://ollama.com/download/windows
  pause
  exit /b 1
)

if "%DEEPSEEK_MODEL%"=="" set DEEPSEEK_MODEL=qwen2.5:7b
echo Downloading model %DEEPSEEK_MODEL% - this can take several minutes...
ollama pull %DEEPSEEK_MODEL%
if errorlevel 1 (
  echo.
  echo Download failed. Check your internet connection and try again.
  pause
  exit /b 1
)
echo.
echo Done. Now double-click start-offline.bat
pause
endlocal
