@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set "BUILD_DIR=%~dp0.win7-build"
set "OUT_DIR=%~dp0release\win7"
echo ================================================
echo          QNOK LEGACY - WINDOWS 7 BUILD
echo ================================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js не найден. Сборку выполняй на Windows 10/11 с Node.js 20 LTS.
  goto failed
)
node -e "const v=Number(process.versions.node.split('.')[0]); if(v<20) process.exit(1)"
if errorlevel 1 (
  echo Для сборки нужен Node.js 20 или новее. На Windows 7 Node.js устанавливать не нужно.
  goto failed
)
if exist "%BUILD_DIR%" rmdir /s /q "%BUILD_DIR%"
mkdir "%BUILD_DIR%"
robocopy "%~dp0" "%BUILD_DIR%" /E /NFL /NDL /NJH /NJS /NP /XD node_modules .git .data dist release .win7-build /XF package.json package-lock.json .env
if errorlevel 8 (
  echo Не удалось подготовить временную папку сборки.
  goto failed
)
copy /y "%~dp0package.win7.json" "%BUILD_DIR%\package.json" >nul
if errorlevel 1 goto failed
cd /d "%BUILD_DIR%"
echo Установка legacy-зависимостей (GramJS + Electron 22)...
call npm install
if errorlevel 1 goto failed
echo Сборка установщика Windows 7...
call npm run build:win7
if errorlevel 1 goto failed
if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"
robocopy "%BUILD_DIR%\release\win7" "%OUT_DIR%" /E /NFL /NDL /NJH /NJS /NP
if errorlevel 8 goto failed
echo.
echo ГОТОВО. Установщик:
echo %OUT_DIR%\QNOK-Legacy-1.1.0-Setup.exe
echo Сборка сделана для Windows 7 SP1 x64.
cd /d "%~dp0"
pause
exit /b 0
:failed
cd /d "%~dp0"
echo.
echo Сборка не завершена. Проверь сообщения об ошибке выше.
pause
exit /b 1
