@echo off
chcp 65001 >nul
echo ==========================================
echo   群鑫观察 - 一键部署脚本
echo ==========================================
echo.

cd /d "%~dp0"

echo [1/3] 正在生成静态文件...
call npx hexo generate
if errorlevel 1 (
    echo [错误] 生成失败，请检查配置
    pause
    exit /b 1
)
echo [1/3] 生成完成
echo.

echo [2/3] 正在部署到 Vercel...
call npx vercel --prod --token vcp_8inElQTFX4FWZbJFXGglFHWoPsaXesw9DBbMY7dexnqnmHlbZR20DJsR
if errorlevel 1 (
    echo [错误] 部署失败
    pause
    exit /b 1
)
echo [2/3] 部署完成
echo.

echo ==========================================
echo   部署成功！
echo   访问地址: https://qunxin-news.vercel.app
echo ==========================================
pause