@echo off
set PYTHONUTF8=1
set OUT=docs/api

@REM 清理旧文件
if exist %OUT% rd /s /q %OUT%
mkdir %OUT%

@REM 生成 nonebot 所有模块文档（跳过 plugins 和 internal 目录）
uv run nb-autodoc nonebot -o %OUT% -s nonebot.plugins -s nonebot.internal

@REM 将 nonebot 目录内容移动到 api 根目录
robocopy docs\api\nonebot docs\api /E /MOVE >nul

echo Done!


