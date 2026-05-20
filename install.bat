@echo off
REM Superfile Installer Wrapper
REM Run this to install superfile with the custom configuration

echo Starting Superfile Installer...
echo.

REM Check if PowerShell is available
where powershell >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: PowerShell is not available on this system.
    echo Please install PowerShell and try again.
    pause
    exit /b 1
)

REM Run the PowerShell script with execution policy bypass
powershell -ExecutionPolicy Bypass -File "%~dp0install-superfile.ps1"

REM Check if the script ran successfully
if %errorlevel% neq 0 (
    echo.
    echo Installation script encountered an error.
    pause
    exit /b 1
)

echo.
echo Installation complete!
pause
