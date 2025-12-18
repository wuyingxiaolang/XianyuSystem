@echo off
echo ==========================================
echo        正在启动闲鱼管理系统 (Pro)
echo ==========================================

:: 1. 启动后端 (新窗口)
echo [1/2] 启动 Python 后端 API...
cd backend
if not exist "venv" (
    echo [错误] 未找到虚拟环境，请先运行 "1_安装环境.bat"
    pause
    exit
)
:: 启动后端
start "Xianyu_Backend_8000" cmd /k "call venv\Scripts\activate && python main.py"

:: 稍微等待后端初始化 (2秒)
timeout /t 2 /nobreak >nul

:: 2. 启动前端 (新窗口)
echo [2/2] 启动 React 前端界面...
cd ..\frontend
start "Xianyu_Frontend" cmd /k "npm run dev"

:: 3. 打开浏览器
:: 再等2秒确保前端 Vite 启动完毕
timeout /t 2 /nobreak >nul
start http://localhost:5173

:: 4. 任务完成，自动退出启动器窗口
exit
