@echo off
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup-china-gateway.ps1"
set "careExit=%ERRORLEVEL%"
pause
exit /b %careExit%
