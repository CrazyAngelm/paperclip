@echo off
setlocal

cd /d "%~dp0"

echo Starting Paperclip...
echo.
echo When the server is ready, open this in your browser:
echo http://localhost:3100
echo.
echo If the address does not open, run stop.bat and then start.bat again.
echo.

echo Cleaning up any stale previous Paperclip process...
call "%~dp0stop.bat" >nul 2>&1

echo.
echo Starting server. Keep this window open while using Paperclip.
echo.

pnpm dev

endlocal
