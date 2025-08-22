@echo off
echo === Hopes Text Editor Installation (Windows) ===
echo.

REM Check if gcc is available
gcc --version >nul 2>&1
if errorlevel 1 (
    echo Error: gcc is not installed or not in PATH
    echo Please install MinGW-w64 or similar C compiler
    echo Download from: https://www.mingw-w64.org/
    pause
    exit /b 1
)

REM Build the editor
echo Building Hopes Text Editor...
gcc -Wall -Wextra -pedantic -std=c99 -o hopes.exe src/hopes.c

if errorlevel 1 (
    echo Build failed! Please check for errors above.
    pause
    exit /b 1
)

REM Create installation directory
if not exist "C:\Program Files\Hopes" mkdir "C:\Program Files\Hopes"

REM Copy executable
copy hopes.exe "C:\Program Files\Hopes\" >nul
if errorlevel 1 (
    echo Failed to copy to Program Files. Trying user directory...
    if not exist "%USERPROFILE%\AppData\Local\Hopes" mkdir "%USERPROFILE%\AppData\Local\Hopes"
    copy hopes.exe "%USERPROFILE%\AppData\Local\Hopes\"
    set "INSTALL_PATH=%USERPROFILE%\AppData\Local\Hopes"
) else (
    set "INSTALL_PATH=C:\Program Files\Hopes"
)

echo.
echo Installation successful!
echo Executable installed to: %INSTALL_PATH%
echo.
echo To use from anywhere, add this path to your system PATH:
echo %INSTALL_PATH%
echo.
echo Or use the full path: "%INSTALL_PATH%\hopes.exe" filename.txt
pause
