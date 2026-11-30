@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0"

rem Launch the PowerShell demo script without relying on the user's ExecutionPolicy.
rem run_demo.ps1 was patched to feed Python via stdin, since Windows PowerShell 5.1
rem strips double quotes from -c arguments passed to native executables.
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& '%~dp0run_demo.ps1' %*"
set "RC=%ERRORLEVEL%"

if not "%RC%"=="0" (
  echo.
  echo run_demo.ps1 exited with code %RC%.
  pause
)

endlocal & exit /b %RC%
