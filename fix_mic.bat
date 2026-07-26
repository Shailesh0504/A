@echo off
REM Double-click this file to disable the microphone enhancements that mute
REM Jarvis. Launching from Explorer lets Windows show the UAC prompt, which it
REM cannot do when the script is started from an editor's terminal.

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Administrator rights needed - requesting elevation...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\fix_mic_enhancements.ps1"
