@echo off
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0install-vlc.ps1"
set "careExit=%ERRORLEVEL%"
pause
exit /b %careExit%
