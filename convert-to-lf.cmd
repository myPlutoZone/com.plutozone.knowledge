@echo off
chcp 65001 > nul

echo ========================================
echo Convert CRLF to LF
echo Root: %~dp0
echo ========================================

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0convert-to-lf.ps1"

echo.
echo Conversion completed.
pause
