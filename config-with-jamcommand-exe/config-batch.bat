@echo off
:: ===============================
:: Ivanti / Pulse Agent Configurator
:: ===============================

cd /d "%~dp0"
echo.
echo Applying Pulse configuration...
echo.

:: Check if jamcommand.exe exists in this folder
if not exist "jamcommand.exe" (
    echo [ERROR] jamcommand.exe not found in this folder!
    pause
    exit /b 1
)

:: Check if any .pulsepreconfig file exists
if not exist "*.pulsepreconfig" (
    echo [ERROR] No .pulsepreconfig file found in this folder!
    pause
    exit /b 1
)

:: Import all .pulsepreconfig files found in this folder
for %%f in (*.pulsepreconfig) do (
    echo Importing configuration file: %%f ...
    jamcommand.exe -importfile "%%f"
)

echo.
echo [SUCCESS] Configuration applied successfully!
pause