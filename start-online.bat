@echo off
setlocal
title GCET AI Timetable Planner
REM Windows launcher. Double-click this file. Works in Command Prompt and PowerShell.
REM Needs Node.js 18+ (https://nodejs.org). Internet is needed once for "npm install" and for the AI.
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Opening the download page...
  echo Install the LTS version, then double-click this file again.
  start "" https://nodejs.org/en/download
  pause
  exit /b 1
)

for /f %%v in ('node -p "process.versions.node.split('.')[0]"') do set NODEMAJOR=%%v
if %NODEMAJOR% LSS 18 (
  echo Your Node.js is version %NODEMAJOR%. This planner needs Node.js 18 or newer.
  echo Download the LTS version from https://nodejs.org and try again.
  pause
  exit /b 1
)

if not exist "node_modules\xlsx" (
  echo Installing Excel support - one time only, needs internet...
  call npm install
  if errorlevel 1 (
    echo.
    echo npm install failed. Check your internet connection and try again.
    echo The planner will still start, but .xlsx upload will not work until this succeeds.
    echo.
  )
)

if "%PORT%"=="" set PORT=3000

set KEYOK=
if defined OPENAI_API_KEY set KEYOK=1
if exist "openai.key" set KEYOK=1
if exist "openai.key.txt" set KEYOK=1
if exist "openai.txt" set KEYOK=1
if exist ".env" set KEYOK=1
if not defined KEYOK (
  echo.
  echo No OpenAI key found, so AI features will be OFF.
  echo Students, the Faculty portal and typed commands still work.
  echo To turn AI on: create a file named openai.key next to server.js, paste your sk-... key, save, and start again.
  echo In Notepad choose "All files" when saving, so it is not saved as openai.key.txt ^(that name also works^).
  echo.
)

echo Starting the planner at http://localhost:%PORT%  ^(close this window to stop it^)
start "" /min cmd /c "timeout /t 3 /nobreak >nul & start "" http://localhost:%PORT%"
node server.js
echo.
echo The planner has stopped.
pause
endlocal
