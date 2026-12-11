@echo off
setlocal

rem Run from the folder containing this batch file.
set "SCRIPT_DIR=%~dp0"
set "FIRMWARE=%SCRIPT_DIR%NanoVNA-H4_DT-1.09.bin"
set "DFU_UTIL=%SCRIPT_DIR%dfu-util.exe"

echo.
echo NanoVNA-H4 DipStick firmware updater
echo ------------------------------------

rem Check that the required firmware file exists.
if not exist "%FIRMWARE%" (
    echo ERROR: Firmware file not found:
    echo        "%FIRMWARE%"
    echo.
    echo Place NanoVNA-H4_DT-1.09.bin in the same folder as this batch file.
    echo.
    pause
    exit /b 1
)

rem Prefer dfu-util.exe beside this batch file; otherwise check the PATH.
if not exist "%DFU_UTIL%" (
    where dfu-util.exe >nul 2>&1
    if errorlevel 1 (
        echo ERROR: dfu-util.exe was not found.
        echo.
        echo Place dfu-util.exe in the same folder as this batch file,
        echo or add its folder to your Windows PATH.
        echo.
        pause
        exit /b 1
    )
    set "DFU_UTIL=dfu-util.exe"
)

echo Firmware: "%FIRMWARE%"
echo DFU utility: "%DFU_UTIL%"
echo.
echo Make sure the NanoVNA-H4 is connected in DFU mode.
echo.

"%DFU_UTIL%" -d 0483:df11 -a 0 -s 0x08000000:leave -D "%FIRMWARE%"
set "DFU_EXIT_CODE=%ERRORLEVEL%"

echo.
if not "%DFU_EXIT_CODE%"=="0" (
    echo ERROR: Firmware update failed. dfu-util exit code: %DFU_EXIT_CODE%
    echo Check that the NanoVNA-H4 is in DFU mode and try again.
) else (
    echo Firmware download command completed successfully.
    echo You can now disconnect and restart the NanoVNA-H4.
)

echo.
pause
exit /b %DFU_EXIT_CODE%
