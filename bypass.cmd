@echo off
REM Windows OOBE Bypass Script - No internet required!
REM This script uses the local unattend.xml file and runs sysprep

REM Get the drive letter where this script is located
set "SCRIPT_DIR=%~dp0"
set "USBDRIVE=%~d0"

REM Check if unattend.xml is in the same directory as this script
if not exist "%SCRIPT_DIR%unattend.xml" (
    REM Try to find the USB drive with unattend.xml
    for %%d in (D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
        if exist %%d:\unattend.xml (
            set "USBDRIVE=%%d:"
            goto :found
        )
    )
    :found
)

REM Verify unattend.xml exists
if not exist "%USBDRIVE%\unattend.xml" (
    echo.
    echo ERROR: unattend.xml not found!
    echo Please ensure unattend.xml is in the same directory as this script.
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Windows OOBE Bypass Script
echo ========================================
echo.
echo Found files on: %USBDRIVE%
echo Copying unattend.xml to C:\Windows\Panther\...

REM Create Panther folder if it doesn't exist
if not exist "C:\Windows\Panther" mkdir "C:\Windows\Panther"

REM Copy unattend.xml to Windows Panther folder
copy "%USBDRIVE%\unattend.xml" "C:\Windows\Panther\unattend.xml" /Y

if errorlevel 1 (
    echo ERROR: Failed to copy unattend.xml!
    pause
    exit /b 1
)

echo Successfully copied unattend.xml
echo Running Sysprep...
echo.

REM Run sysprep with the unattend.xml file
%WINDIR%\System32\Sysprep\Sysprep.exe /oobe /unattend:C:\Windows\Panther\unattend.xml /reboot
