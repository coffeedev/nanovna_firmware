@echo off
setlocal

rem Change to the folder containing this batch file.
cd /d "%~dp0"

set "FIRMWARE=NanoVNA.H4.v1.2.46.bin"
set "DFUUTIL="

echo.
echo NanoVNA-H4 Original Firmware Update
echo ===================================
echo.

rem Check that the firmware file exists beside this batch file.
if not exist "%FIRMWARE%" (
    echo ERROR: Firmware file not found:
    echo        "%CD%\%FIRMWARE%"
    echo.
    echo Place %FIRMWARE% in the same folder as this batch file.
    goto :error
)

rem Prefer dfu-util.exe in the same folder as this batch file.
if exist "%~dp0dfu-util.exe" (
    set "DFUUTIL=%~dp0dfu-util.exe"
) else (
    rem Otherwise, check whether dfu-util.exe is available on PATH.
    where dfu-util.exe >nul 2>&1
    if not errorlevel 1 set "DFUUTIL=dfu-util.exe"
)

if not defined DFUUTIL (
    echo ERROR: dfu-util.exe was not found.
    echo.
    echo Place dfu-util.exe in the same folder as this batch file,
    echo or add its folder to the Windows PATH.
    goto :error
)

echo Firmware: %FIRMWARE%
echo DFU utility: %DFUUTIL%
echo.
echo Make sure the NanoVNA-H4 is connected in DFU mode.
echo.

"%DFUUTIL%" -d 0483:df11 -a 0 -s 0x08000000:leave -D "%FIRMWARE%"
if errorlevel 1 (
    echo.
    echo ERROR: Firmware programming failed.
    goto :error
)

echo.
echo Firmware programming completed successfully.
echo Disconnect and power-cycle the NanoVNA-H4.
goto :done

:error
echo.
echo Update stopped.
pause
exit /b 1

:done
echo.
pause
exit /b 0
