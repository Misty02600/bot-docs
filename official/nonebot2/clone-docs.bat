@echo off
chcp 65001 >nul
setlocal

REM Clone NoneBot2 documentation only using sparse checkout
REM This script ONLY downloads the website/docs directory

set REPO_URL=https://github.com/nonebot/nonebot2.git
set TARGET_DIR=nonebot2
set DOCS_PATH=website/docs

echo 🚀 Cloning NoneBot2 repository (docs only)...

REM Partial clone without blobs and without checkout
git clone --filter=blob:none --no-checkout %REPO_URL% %TARGET_DIR%

REM Enter the repository directory
cd %TARGET_DIR%
if errorlevel 1 (
    echo ❌ Failed to enter directory
    exit /b 1
)

REM Enable sparse checkout
git config core.sparseCheckout true

REM Create sparse-checkout file with patterns (non-cone mode pattern)
REM This explicitly includes only website/docs/**
mkdir .git\info 2>nul
echo /%DOCS_PATH%/> .git\info\sparse-checkout

REM Checkout the files
git checkout

echo ✅ Done! Documentation is available in: %TARGET_DIR%\%DOCS_PATH%

endlocal
