@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ==================================================
echo   NoHackMCMods - Push local folder to GitHub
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
    echo [1/4] Initializing Git repository in current folder...
    git init -b main
    git remote add origin https://github.com/NoHackPlayer/NoHackMCMods.git
    git fetch origin main
    if not errorlevel 1 (
        git reset --mixed origin/main
    )
) else (
    git remote get-url origin >nul 2>nul
    if errorlevel 1 (
        git remote add origin https://github.com/NoHackPlayer/NoHackMCMods.git
    )
)

echo [2/4] Scanning for large files (^>= 50 MB) for Git LFS...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$root = (Get-Location).Path; " ^
  "$attrFile = Join-Path $root '.gitattributes'; " ^
  "$existing = if (Test-Path $attrFile) { Get-Content $attrFile -Raw } else { '' }; " ^
  "Get-ChildItem -Recurse -File | Where-Object { $_.FullName -notmatch '\\\.git\\' -and $_.Length -ge 52428800 } | ForEach-Object { " ^
  "  $rel = $_.FullName.Substring($root.Length + 1).Replace('\', '/'); " ^
  "  if ($existing -notlike \"*$rel*\") { " ^
  "    Write-Host ('  [LFS] ' + $rel + ' (' + [math]::Round($_.Length / 1MB, 1) + ' MB)'); " ^
  "    & git lfs track $rel | Out-Null; " ^
  "  } " ^
  "}"

echo [3/4] Staging and committing files...
git add -A
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Sync MC mod folder (%date% %time%)"
) else (
    echo   No new local changes to commit.
)

echo [4/4] Syncing with GitHub (origin/main)...
git pull --rebase --autostash origin main
if errorlevel 1 (
    echo [WARN] Rebase had a conflict or remote issue. Please check above output.
    pause
    exit /b 1
)

git push -u origin main
if errorlevel 1 (
    echo [ERROR] Push failed! Check your GitHub login or file sizes.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] All files in "%CD%" are synced to GitHub!
pause
