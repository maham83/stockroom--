@echo off
cd /d "%~dp0"
echo Testing Groq connection via the local StockRoom backend...
curl.exe -s -X POST "http://127.0.0.1:5000/api/test-groq" -H "Content-Type: application/json" -d "{}"
echo.
echo If it says 401, create a fresh API key at https://console.groq.com/keys and replace backend\.env.
pause
