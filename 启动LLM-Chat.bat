@echo off
chcp 65001 >nul 2>&1
title LLM Chat - 本地启动
echo.
echo  ╭─────────────────────────────────────╮
echo  │   LLM Chat 本地启动工具             │
echo  ╰─────────────────────────────────────╯
echo.

:: ═══════════════════════════════════════
::  配置区（可修改）
:: ═══════════════════════════════════════
set "REPO_URL=https://github.com/leisvip/llm-chat.git"
set "REPO_DIR=llm-chat"
set "PORT=8080"

:: ═══════════════════════════════════════
::  Step 1: 检查并拉取代码
:: ═══════════════════════════════════════
if exist "%REPO_DIR%\.git" (
    echo  [1/3] 仓库已存在，拉取最新代码...
    cd "%REPO_DIR%"
    git pull --quiet 2>nul
) else (
    echo  [1/3] 首次运行，克隆仓库...
    git clone --depth 1 "%REPO_URL%" "%REPO_DIR%" 2>nul
    if errorlevel 1 (
        echo  ❌ Git 克隆失败！请确认已安装 Git
        echo     下载地址: https://git-scm.com/download/win
        pause
        exit /b 1
    )
    cd "%REPO_DIR%"
)
echo  ✅ 代码就绪

:: ═══════════════════════════════════════
::  Step 2: 检测可用的本地服务器
:: ═══════════════════════════════════════
echo  [2/3] 检测本地服务器...

set "SERVER_CMD="
set "SERVER_NAME="

:: 方案 A: Node.js http-server（最佳）
where npx >nul 2>&1 && (
    set "SERVER_CMD=npx -y http-server -p %PORT% -c-1 --cors"
    set "SERVER_NAME=Node.js http-server"
    goto :server_found
)

:: 方案 B: Python 3
where python >nul 2>&1 && (
    set "SERVER_CMD=python -m http.server %PORT%"
    set "SERVER_NAME=Python http.server"
    goto :server_found
)

:: 方案 C: Python 2
where python2 >nul 2>&1 && (
    set "SERVER_CMD=python2 -m SimpleHTTPServer %PORT%"
    set "SERVER_NAME=Python SimpleHTTPServer"
    goto :server_found
)

:: 方案 D: 无服务器，直接打开文件
echo  ⚠️  未找到 Node.js 或 Python，将直接打开 HTML 文件
echo     部分功能（CORS）可能受限，建议安装 Node.js
echo     下载地址: https://nodejs.org/
set "SERVER_NAME=file://"
goto :open_direct

:server_found
echo  ✅ 使用 %SERVER_NAME%

:: ═══════════════════════════════════════
::  Step 3: 启动服务并打开浏览器
:: ═══════════════════════════════════════
echo  [3/3] 启动本地服务器（端口 %PORT%）...
echo.
echo  ┌─────────────────────────────────────┐
echo  │  🌐 访问地址: http://localhost:%PORT%  │
echo  │  按 Ctrl+C 停止服务器               │
echo  └─────────────────────────────────────┘
echo.

:: 延迟 1 秒后打开浏览器
start "" /b cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:%PORT%"

:: 启动服务器
%SERVER_CMD%
goto :end

:open_direct
echo  [3/3] 直接打开 HTML 文件...
start "" "%~dp0%REPO_DIR%\index.html"

:end
pause
