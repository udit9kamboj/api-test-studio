@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (echo Node.js 22 or newer is required.& pause & exit /b 1)
node --help | findstr /C:"--use-system-ca" >nul
if errorlevel 1 (
  start "API Test Studio v1.1" cmd /k node server.js
) else (
  start "API Test Studio v1.1" cmd /k node --use-system-ca server.js
)
timeout /t 2 /nobreak >nul
start "" http://127.0.0.1:8787
