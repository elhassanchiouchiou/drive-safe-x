@echo off
cd /d "%~dp0"
.venv\Scripts\python.exe Python\dashboard.py --port COM8 --http 8000
pause
