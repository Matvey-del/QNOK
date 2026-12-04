@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist node_modules (
  echo Сначала запусти install.bat
  pause
  exit /b 1
)
if not exist .env call npm run setup
call npm run dev
pause
