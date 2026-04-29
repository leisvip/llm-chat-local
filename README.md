# LLM Chat 本地运行指南

> 在 Windows 10 上本地运行 LLM Chat 项目。

## 快速开始

双击 `启动LLM-Chat.bat` 即可。

脚本会自动：

1. 从 GitHub 克隆/更新代码
2. 检测可用的本地服务器（Node.js > Python > 直接打开）
3. 启动服务并打开浏览器

## 前置条件

| 工具 | 必须？ | 说明 |
|------|--------|------|
| Git | ✅ 必须 | 用于拉取代码。[下载地址](https://git-scm.com/download/win) |
| Node.js | 推荐 | 提供最佳本地服务器体验。[下载地址](https://nodejs.org/) |
| Python | 可选 | 备选方案。[下载地址](https://www.python.org/) |

### 最简安装（只需 Git）

如果只有 Git，脚本会直接打开 `index.html` 文件。部分浏览器功能（CORS 直连 API）可能受限。

### 推荐安装（Git + Node.js）

```bash
# 安装 Node.js 后，脚本会自动使用 http-server
# 无需额外安装任何依赖
```

## 服务器方案对比

| 方案 | 启动速度 | CORS 支持 | 自动打开浏览器 |
|------|----------|-----------|----------------|
| Node.js `http-server` | 快（首次需下载） | ✅ | ✅ |
| Python `http.server` | 即时 | ❌ | ✅ |
| 直接打开文件 | 即时 | ❌ | ✅ |

## 使用方式

### 1. 首次使用

```
双击 启动LLM-Chat.bat
  → 自动克隆仓库
  → 启动本地服务器
  → 浏览器自动打开 http://localhost:8080
  → 在页面中点击「⚙️ 设定」配置 API
```

### 2. 日常使用

```
双击 启动LLM-Chat.bat
  → 自动拉取最新代码
  → 启动本地服务器
  → 浏览器自动打开
```

### 3. 停止服务

在命令行窗口按 `Ctrl + C`。

## 自定义配置

编辑 `启动LLM-Chat.bat` 顶部的配置区：

```batch
set "REPO_URL=https://github.com/leisvip/llm-chat.git"  :: 仓库地址
set "REPO_DIR=llm-chat"                                   :: 本地目录名
set "PORT=8080"                                           :: 端口号
```

## 常见问题

### Q: 双击 bat 文件闪退？

右键 → 以管理员身份运行，或在命令行中手动执行。

### Q: Git 克隆失败？

1. 检查网络连接
2. 确认 Git 已安装：命令行输入 `git --version`
3. 如果需要代理：`git config --global http.proxy http://127.0.0.1:端口`

### Q: 浏览器打开后是空白页？

等待 2-3 秒让服务器完全启动，然后刷新页面。

### Q: 如何更新到最新版本？

再次双击 `启动LLM-Chat.bat`，脚本会自动 `git pull`。

## 文件结构

```
llm-chat-local/
├── 启动LLM-Chat.bat          ← 一键启动脚本
├── README.md                  ← 本文件
└── llm-chat/                  ← 自动克隆的仓库
    ├── index.html             ← 主页面
    ├── 404.html               ← SPA 路由回退
    ├── .nojekyll              ← GitHub Pages 配置
    └── llm-chat-deploy-report-v2.md  ← 部署报告
```
