@echo off
cd /d "%~dp0\.."
chcp 65001 >nul
title WP Sayim - Google Play AAB Olustur

echo.
echo   ============================================
echo     WP Sayim - Google Play Release AAB
echo   ============================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0_set_play_version.ps1"
if errorlevel 1 (
    echo.
    echo   [HATA] Surum guncellenemedi veya iptal edildi.
    pause
    exit /b 1
)

set LAST_VERSION=
if exist docs\version.json (
    for /f "usebackq tokens=*" %%a in (`powershell -NoProfile -Command "(Get-Content docs\version.json | ConvertFrom-Json).version"`) do set LAST_VERSION=%%a
)
if "%LAST_VERSION%"=="" (
    set LAST_VERSION=Play_Surumu
)

echo.
echo   Build basliyor (BUILD_VERSION=%LAST_VERSION%)...
echo.

call C:\Users\Halil\.shorebird\bin\shorebird.bat release android --artifact=aab '--' --no-tree-shake-icons --dart-define="BUILD_VERSION=%LAST_VERSION%"
if errorlevel 1 (
    echo.
    echo   [HATA] AAB derleme basarisiz!
    pause
    exit /b 1
)

echo.
echo   ============================================
echo     AAB BUILD BASARILI!
echo     AAB      : build\app\outputs\bundle\release\app-release.aab
if exist "build\app\outputs\native-debug-symbols\release\native-debug-symbols.zip" (
    echo     Semboller: build\app\outputs\native-debug-symbols\release\native-debug-symbols.zip
)
echo   ============================================
echo.

explorer "build\app\outputs\bundle\release"
pause
