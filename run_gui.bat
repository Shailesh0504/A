@echo off
cd /d "%~dp0"
set "PY=%~dp0.venv\Scripts\pythonw.exe"
if not exist "%PY%" set "PY=%~dp0.venv\Scripts\python.exe"
if not exist "%PY%" (
  echo venv nahi mila. Pehle: python -m venv .venv
  echo phir: .venv\Scripts\python.exe -m pip install -e ".[voice]"
  exit /b 1
)
start "" "%PY%" -m jarvis --gui %*
