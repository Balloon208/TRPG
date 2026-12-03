@echo off
rem TRPG build. Usage: build.cmd [release^|debug]   (details in build.ps1)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0build.ps1" %*
exit /b %ERRORLEVEL%
