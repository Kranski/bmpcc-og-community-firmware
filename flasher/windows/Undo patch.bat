@echo off
rem Put Blackmagic's Camera Setup files back
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" & exit /b)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0patch_camerasetup_win.ps1" restore
echo.
pause
