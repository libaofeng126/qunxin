@echo off
chcp 65001 >nul
echo ==========================================
echo   安装依赖
echo ==========================================
cd /d "%~dp0"
echo 正在安装 npm 依赖...
call npm install
echo.
echo 依赖安装完成！
echo 接下来可以双击 deploy.bat 部署网站
pause