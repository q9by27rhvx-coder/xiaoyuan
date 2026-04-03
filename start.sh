#!/bin/bash
echo "========================================="
echo "  校园综合智慧管理系统 - 前端启动脚本"
echo "========================================="

# 检查 Node.js
if ! command -v node &> /dev/null
then
    echo "错误: 未检测到 Node.js，请先安装 Node.js (https://nodejs.org/)"
    exit 1
fi

echo "[1/3] 检测到 Node.js: $(node -v)"

echo "[2/3] 正在安装依赖包..."
npm install

if [ $? -ne 0 ]; then
    echo "错误: 依赖安装失败，请检查网络或npm配置。"
    exit 1
fi

echo "[3/3] 正在启动开发服务器..."
echo "========================================="
echo "  服务已启动！"
echo "  请在浏览器中访问: http://localhost:5173"
echo "  (如果需要通过公网访问，请访问服务器的IP:5173)"
echo "========================================="
npm run dev -- --host 0.0.0.0
