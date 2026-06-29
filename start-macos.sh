#!/bin/bash
# Mineradio macOS 启动脚本
# 自动处理 ELECTRON_RUN_AS_NODE 环境变量冲突

cd "$(dirname "$0")"

# 关键：必须清除 ELECTRON_RUN_AS_NODE，否则 Electron 无法正常启动
if [ -n "$ELECTRON_RUN_AS_NODE" ]; then
    echo "[Mineradio] 检测到 ELECTRON_RUN_AS_NODE=$ELECTRON_RUN_AS_NODE，自动清除..."
    unset ELECTRON_RUN_AS_NODE
fi

# 清除可能冲突的 NODE_OPTIONS
export NODE_OPTIONS=

echo "[Mineradio] 启动中..."
echo "======================================================"

# 启动 Electron
npx electron .

echo ""
echo "[Mineradio] 已退出"
