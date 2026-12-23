@echo off
rem ASCII only. Put this file and laptop.ini in the AISeojae folder on each laptop, then double-click.
rem Serves Gemma 4 26B to your own Tailscale network only (port 8080).
setlocal
set "HOSTIP=%~1"
if not defined HOSTIP for /f %%i in ('tailscale ip -4') do set "HOSTIP=%%i"
if not defined HOSTIP (
  echo Tailscale is not connected. Sign in to Tailscale first.
  pause
  exit /b 1
)
echo Address for config.json:  http://%HOSTIP%:8080/v1
cd /d "%~dp0"
llama-current\llama-server.exe --models-preset laptop.ini --models-max 1 --host %HOSTIP% --port 8080
pause
