@echo off
setlocal
cd /d "%~dp0"
title StockRoom - First Time Setup

echo ==========================================
echo       STOCKROOM - FIRST TIME SETUP
echo ==========================================
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo ERROR: Node.js is not installed or not in PATH.
  echo Install the LTS version from https://nodejs.org/ then reopen this window.
  pause
  exit /b 1
)
where npm >nul 2>nul
if errorlevel 1 (
  echo ERROR: npm is not available. Reinstall Node.js LTS and reopen this window.
  pause
  exit /b 1
)
where python >nul 2>nul
if errorlevel 1 (
  echo ERROR: Python is not installed or not in PATH.
  pause
  exit /b 1
)

echo [1/4] Installing frontend packages...
call npm install
if errorlevel 1 goto failed

echo.
echo [2/4] Creating Python virtual environment...
if not exist "backend\venv\Scripts\python.exe" (
  python -m venv backend\venv
  if errorlevel 1 goto failed
)

echo.
echo [3/4] Installing backend packages...
call backend\venv\Scripts\python.exe -m pip install -r backend\requirements.txt
if errorlevel 1 goto failed

echo.
echo [4/4] Preparing Groq settings...
if not exist "backend\.env" (
  copy "backend\.env.example" "backend\.env" >nul
)

echo.
echo SETUP COMPLETE!
echo.
echo IMPORTANT: Open backend\.env and paste your FULL Groq API key.
echo Keep the key private. Do not paste it into the chat or frontend files.
echo Then double-click RUN_STOCKROOM.bat.
echo.
start "" notepad "%~dp0backend\.env"
pause
exit /b 0

:failed
echo.
echo Setup failed. Copy the error shown above and share it (do not share your API key).
pause
exit /b 1
