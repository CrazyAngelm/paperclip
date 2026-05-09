@echo off
setlocal

cd /d "%~dp0"

echo Stopping Paperclip...

rem Ask Paperclip's own dev service manager to stop registered dev runners.
call pnpm dev:stop >nul 2>&1

rem Fallback: kill anything still listening on the default Paperclip web port.
for /f "tokens=5" %%P in ('netstat -ano ^| findstr /R /C:":3100 .*LISTENING"') do (
  taskkill /PID %%P /F /T >nul 2>&1
)

rem Fallback: kill stale embedded Postgres belonging to this Paperclip instance.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-CimInstance Win32_Process | Where-Object { $_.Name -eq 'postgres.exe' -and $_.CommandLine -like '*\.paperclip\instances\default\db*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }" >nul 2>&1

rem Mark old runtime service registry records stale so next start is clean.
for %%F in ("%USERPROFILE%\.paperclip\instances\default\runtime-services\paperclip-dev-paperclip-dev-watch-*.json") do (
  if exist "%%~fF" ren "%%~fF" "%%~nxF.stale" >nul 2>&1
)

echo Paperclip stopped.

endlocal
