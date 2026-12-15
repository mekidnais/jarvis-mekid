@echo off
set "APPDIR=%~dp0showcase\tauri\src-tauri\target\release"
cd /d "%APPDIR%"
start "Jarvis Sandbox" "%APPDIR%\jarvis.exe"
