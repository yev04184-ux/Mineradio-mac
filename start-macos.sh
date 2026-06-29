#!/bin/bash
# Mineradio macOS 启动脚本
cd "$(dirname "$0")"
[ -n "$ELECTRON_RUN_AS_NODE" ] && echo "[Mineradio] 清除 ELECTRON_RUN_AS_NODE..." && unset ELECTRON_RUN_AS_NODE
export NODE_OPTIONS=
echo "[Mineradio] 启动中..."
npx electron .
echo "[Mineradio] 已退出"
