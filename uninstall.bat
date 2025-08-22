@echo off
echo === Hopes Text Editor Uninstall (Windows) ===
echo.

if exist "C:\Program Files\Hopes\hopes.exe" (
    del "C:\Program Files\Hopes\hopes.exe"
    rmdir "C:\Program Files\Hopes" 2>nul
    echo Removed from Program Files
)

if exist "%USERPROFILE%\AppData\Local\Hopes\hopes.exe" (
    del "%USERPROFILE%\AppData\Local\Hopes\hopes.exe"
    rmdir "%USERPROFILE%\AppData\Local\Hopes" 2>nul
    echo Removed from user directory
)

echo.
echo Hopes Text Editor has been uninstalled.
echo You may need to manually remove the PATH entry if you added one.
pause
