@echo off
title Ventrite Cursors
if not exist "%~dp0setup.ps1" (
  echo Please extract the whole zip first, then run Uninstall again.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup.ps1" -Uninstall
echo.
pause