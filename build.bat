@echo off
REM Build Script for SignTool Pro
REM Builds the application to a Windows EXE using PyInstaller

echo.
echo ========================================
echo SignTool Pro - Build Script
echo ========================================
echo.

REM Check if Python is available
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found. Please install Python 3.8+
    pause
    exit /b 1
)

REM Install dependencies
echo Installing dependencies...
pip install -r requirements.txt

REM Check for PyInstaller
pip show pyinstaller >nul 2>&1
if errorlevel 1 (
    echo Installing PyInstaller...
    pip install pyinstaller
)

REM Clean previous builds
echo Cleaning previous builds...
if exist "dist" rmdir /s /q dist
if exist "build" rmdir /s /q build

REM Build EXE
echo Building EXE with PyInstaller...
pyinstaller --onefile --name SignToolPro --windowed --icon=icon.ico main.py

if errorlevel 1 (
    echo.
    echo ERROR: Build failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build completed successfully!
echo EXE location: dist\SignToolPro.exe
echo ========================================
echo.

REM Optional: UPX compression
echo Would you like to compress with UPX? (y/n)
set /p compress=
if /i "%compress%"=="y" (
    where upx >nul 2>&1
    if not errorlevel 1 (
        echo Compressing with UPX...
        upx --best --compress-icons=0 dist\SignToolPro.exe
    ) else (
        echo UPX not found. Skipping compression.
    )
)

pause
