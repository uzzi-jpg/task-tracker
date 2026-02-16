@echo off
echo ================================
echo Task Tracker - Build Script
echo ================================
echo.

echo Checking for Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed!
    echo Please download from: https://nodejs.org/
    pause
    exit /b
)

echo Node.js found!
echo.

echo Installing dependencies...
call npm install

echo.
echo ================================
echo Choose what to do:
echo ================================
echo 1. Run app (test)
echo 2. Build Windows installer
echo 3. Build all platforms
echo.

set /p choice="Enter choice (1-3): "

if "%choice%"=="1" (
    echo.
    echo Starting app...
    npm start
) else if "%choice%"=="2" (
    echo.
    echo Building Windows installer...
    npm run build-win
    echo.
    echo Done! Check the 'dist' folder
    pause
) else if "%choice%"=="3" (
    echo.
    echo Building all platforms...
    npm run build-win
    npm run build-mac
    npm run build-linux
    echo.
    echo Done! Check the 'dist' folder
    pause
) else (
    echo Invalid choice!
    pause
)
