@echo off
cd /d "%~dp0"
.venv\Scripts\python.exe Python\main.py --vision-only
pause
