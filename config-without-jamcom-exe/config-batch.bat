@echo off
cd /d "%~dp0"


::check if jamcommand.exe exist in the path 
if exist "%ProgramFiles(x86)%\Common Files\Pulse Secure\JamUI\jamcommand.exe" (
	set JAM="%ProgramFiles(x86)%\Common Files\Pulse Secure\JamUI\jamcommand.exe"
	
)else ( 
	echo [ERROR] jamcommand.exe not found!
	pause
) 

:: Check if any .pulsepreconfig file exists
if not exist "*.pulsepreconfig" (
    echo [ERROR] No .pulsepreconfig file found in this folder!
    pause
    exit /b 1
)

for %%f in (*.pulsepreconfig) do (
    echo Importing %%f ...
    %JAM% -importfile "%%f"
)

echo Done!
pause
	
exit /b