@echo off
chcp 65001 >nul
echo ==========================================
echo   群鑫观察 - 本地预览脚本
echo ==========================================
echo.

cd /d "%~dp0"

echo [1/2] 正在生成静态文件...
call npx hexo generate
if errorlevel 1 (
    echo [错误] 生成失败，请检查配置
    pause
    exit /b 1
)
echo [1/2] 生成完成 ✓
echo.

echo [2/2] 正在启动本地预览...
echo   访问地址: http://localhost:4000
echo   按 Ctrl+C 可停止预览
echo.
call npx hexo server