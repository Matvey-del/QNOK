@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ========================================
echo          QNOK MESSENGER SETUP
echo ========================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js не найден. Установи Node.js 20 или новее: https://nodejs.org/
  pause
  exit /b 1
)
node --version
call npm install
if errorlevel 1 (
  echo Ошибка установки зависимостей.
  pause
  exit /b 1
)
call npm run setup
if errorlevel 1 (
  echo Не удалось создать .env.
  pause
  exit /b 1
)
echo.
echo Создай новое API-приложение с другого Telegram developer номера/аккаунта и вставь новую пару в .env.
echo Не используй API hash, который был отправлен в чат: считай его раскрытым.
notepad .env
pause
