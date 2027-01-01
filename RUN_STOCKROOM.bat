@echo off
setlocal
cd /d "%~dp0"
title StockRoom Launcher

if not exist "backend\venv\Scripts\python.exe" (
  echo Please run INSTALL.bat once before starting StockRoom.
  pause
  exit /b 1
)
if not exist "backend\.env" (
  copy "backend\.env.example" "backend\.env" >nul
  echo Created backend\.env. Add your Groq API key, save the file, then run this again.
  start "" notepad "%~dp0backend\.env"
  pause
  exit /b 1
)
findstr /C:"PASTE_YOUR_GROQ_API_KEY_HERE" "backend\.env" >nul
if not errorlevel 1 (
  echo Your Groq API key has not been added yet.
  echo Paste the full key into backend\.env, save it, then run this again.
  start "" notepad "%~dp0backend\.env"
  pause
  exit /b 1
)

echo Starting StockRoom backend...
start "StockRoom Backend" cmd /k "cd /d ""%~dp0backend"" && call venv\Scripts\activate.bat && python app.py"

echo Waiting for backend health check...
set attempts=0
:wait_backend
set /a attempts+=1
curl.exe -fsS "http://127.0.0.1:5000/api/health" >nul 2>&1
if not errorlevel 1 goto backend_ready
if %attempts% GEQ 25 goto backend_timeout
timeout /t 1 /nobreak >nul
goto wait_backend

:backend_ready
echo Backend is ready. Starting dashboard...
start "StockRoom Dashboard" cmd /k "cd /d ""%~dp0"" && npm run dev"
echo.
echo StockRoom is starting.
echo Dashboard: http://localhost:5173
echo Backend health: http://127.0.0.1:5000/api/health
echo Keep both windows open while using StockRoom.
echo.
pause
exit /b 0

:backend_timeout
echo WARNING: Backend did not respond within 25 seconds.
echo Check the StockRoom Backend window for an error, then start the dashboard manually with npm run dev.
pause
exit /b 1
