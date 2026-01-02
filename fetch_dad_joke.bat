@echo off
set "script_path=%~dp0fetch_dad_joke.ps1"
if not exist "%script_path%" (
    echo Error: PowerShell script not found at %script_path%
    pause
    exit /b 1
)
powershell -ExecutionPolicy Bypass -File "%script_path%"
if errorlevel 1 (
    echo Error occurred while running the PowerShell script.
    pause
)
