@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==================================================
echo   NoHackMCMods - Sync updates from GitHub
echo   Folder: %CD%
echo ==================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Git is not installed!
    echo Download: https://git-scm.com/download/win
    pause
    exit /b 1
)

git lfs version >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Git LFS is not installed!
    echo Download: https://git-lfs.com
    pause
    exit /b 1
)

git lfs install >nul

if not exist ".git" (
    echo [ERROR] This folder is not linked to GitHub yet.
    echo Run push-to-github.bat once first to initialize and link the folder.
    pause
    exit /b 1
)

echo [1/2] Pulling latest commits from origin/main...
git pull --rebase --autostash origin main
if errorlevel 1 (
    echo [ERROR] Pull failed! Resolve any conflict above and try again.
    pause
    exit /b 1
)

echo [2/2] Downloading any updated Git LFS files...
git lfs pull
if errorlevel 1 (
    echo [ERROR] Git LFS pull failed!
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Local folder is up to date with GitHub!
pause
