@echo off
rem Patch Camera Setup 10.4 with Blackmagic's original Pocket firmware
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" & exit /b)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0patch_camerasetup_win.ps1" stock
echo.
pause
