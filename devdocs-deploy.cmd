@echo off
rem Wrapper so `devdocs-deploy` works from cmd.exe (and any shell on PATH).
rem %~dp0 = directory of this .cmd (with trailing backslash); keeps source
rem resolution anchored to the repo regardless of the caller's cwd.
if /i "%~1"=="--help" goto :help
if /i "%~1"=="-h"     goto :help
if /i "%~1"=="/?"     goto :help
if /i "%~1"=="help"   goto :help
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0devdocs-deploy.ps1" %*
exit /b %ERRORLEVEL%

:help
echo Usage: devdocs-deploy [TARGET_DIR] [-Force]
echo.
echo   TARGET_DIR   Destination directory ^(created if needed^). Default: current dir.
echo   -Force       Overwrite an existing devdocs\ folder in the target.
echo.
echo Copies the devdocs\ template into TARGET_DIR\devdocs.
exit /b 0
