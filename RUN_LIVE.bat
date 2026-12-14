@echo off
cd /d "%~dp0"
.venv\Scripts\python.exe Python\main.py --port COM8
pause
