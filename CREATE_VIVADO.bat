@echo off
cd /d "%~dp0"
set "VIVADO=C:\Xilinx\Vivado\2018.1\bin\vivado.bat"
if not exist "%VIVADO%" (
 echo Vivado not found at default path. Open Vivado Tcl Console and source create_project.tcl.
 pause
 exit /b 1
)
call "%VIVADO%" -mode gui -source "%~dp0create_project.tcl"
