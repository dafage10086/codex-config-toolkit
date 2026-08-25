@echo off
setlocal

set "SCRIPT=%~dp0codex-instruct.py"

if not exist "%SCRIPT%" (
    echo [ERROR] Script not found:
    echo "%SCRIPT%"
    pause
    exit /b 1
)

py -3 --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Real Python 3 is not installed.
    pause
    exit /b 1
)

echo Using Python:
py -3 -c "import sys; print(sys.executable)"
echo.

py -3 "%SCRIPT%"
set "CODE=%ERRORLEVEL%"

echo.
echo Finished with exit code %CODE%.
pause
exit /b %CODE%
