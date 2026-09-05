@echo off
chcp 65001 >nul
title Photo Edit Studio - Local Server
cd /d "%~dp0"
echo ================================================
echo   Photo Edit Studio - starting...
echo ================================================

where py >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8421
    echo Server: http://localhost:8421  (close this window to stop)
    py -3 serve.py 8421
    goto :end
)

where python >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8421
    echo Server: http://localhost:8421  (close this window to stop)
    python serve.py 8421
    goto :end
)

where node >nul 2>nul
if %errorlevel%==0 (
    start "" http://localhost:8421
    echo Server: http://localhost:8421  (close this window to stop)
    npx --yes serve -l 8421 .
    goto :end
)

echo.
echo [!] Python or Node.js not found.
echo     Please install Python from https://www.python.org/downloads/
echo     (check "Add to PATH" during install) then run this file again.
echo.
pause

:end
