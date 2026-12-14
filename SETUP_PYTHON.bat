@echo off
cd /d "%~dp0"
python -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install -r Python\requirements.txt
if errorlevel 1 goto fail
echo Installation complete.
pause
exit /b 0
:fail
echo Installation failed. Check the error above.
pause
