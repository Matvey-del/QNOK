@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist node_modules call npm install
if not exist .env call npm run setup
call npm run build
if errorlevel 1 (
  echo Build failed.
  pause
  exit /b 1
)
set NODE_ENV=production
call npm start
pause
