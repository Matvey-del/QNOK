@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo QNOK Legacy устанавливается обычным установщиком Windows.
echo На Windows 7 не нужно устанавливать Node.js или Python.
if exist "release\win7\QNOK-Legacy-1.1.0-Setup.exe" (
  start "" "release\win7\QNOK-Legacy-1.1.0-Setup.exe"
) else (
  echo Сначала собери установщик на Windows 10/11 через build-win7.bat.
  pause
)
