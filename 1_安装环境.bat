@echo off
echo ==========================================
echo       正在初始化 Windows 本地运行环境
echo ==========================================

:: 1. 检查 Node.js
node -v >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Node.js，请先安装 Node.js！
    pause
    exit
)

:: 2. 检查 Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Python，请先安装 Python！
    pause
    exit
)

echo.
echo [1/4] 正在安装前端框架 (Vite + React)...
if not exist "frontend" (
    call npm create vite@latest frontend -- --template react-ts
) else (
    echo 前端目录已存在，跳过创建...
)

echo.
echo [2/4] 正在安装前端依赖 (TailwindCSS 等)...
cd frontend
call npm install
call npm install -D tailwindcss postcss autoprefixer
call npx tailwindcss init -p
call npm install lucide-react axios framer-motion clsx tailwind-merge
cd ..

echo.
echo [3/4] 正在配置后端虚拟环境...
cd backend
if not exist "venv" (
    python -m venv venv
)
call venv\Scripts\activate

echo.
echo [4/4] 正在安装后端依赖库...
pip install -r requirements.txt

echo.
echo ==========================================
echo        环境安装完成！请修改 Tailwind 配置
echo ==========================================
echo 请务必手动修改 frontend/tailwind.config.js 
echo (参考之前的教程，或让 AI 直接生成该文件内容)
echo.
pause
