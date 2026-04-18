@echo off
REM Deployment batch script for aisulusia.com
REM Navigate to the directory where this script is located
cd /d "%~dp0"

REM Run the PowerShell deployment script
powershell.exe -ExecutionPolicy Bypass -File "deploy.ps1"

pause
