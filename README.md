# Mineradio — macOS（非官方 fork / unofficial fork）

> [!NOTE]
> 这是 Mineradio 的 **非官方** macOS (arm64) 适配。本项目与 [XxHuberrr](https://github.com/XxHuberrr) 及 Mineradio 原作者**无隶属关系、未经其背书**。
>
> 原项目名称、Logo 及所有原始视觉设计均归原作者所有。

## 👉 原项目

[XxHuberrr/Mineradio](https://github.com/XxHuberrr/Mineradio) — 桌面沉浸式音乐播放器，融合天气电台、歌词舞台、粒子视觉和 3D 歌单架。原项目仅提供 Windows 安装包。

## 📦 下载

从 [Releases](https://github.com/yev04184-ux/Mineradio-mac/releases) 页面下载最新的 `.dmg` 安装包。

## ⚙️ 安装

1. 下载 `.dmg`
2. 双击挂载，将 Mineradio 拖入 `Applications`
3. 首次打开时：**右键 → 打开**（因其未通过 Apple 代码签名）

## 🔧 适配说明

- 构建配置：DMG 打包（arm64）
- 图标：`.ico` → `.icns` 转换
- GPU：平台判断，macOS 跳过 d3d11
- 启动：内置 `start-macos.sh`，自动清除冲突环境变量

## ⚠️ 已知问题

- 桌面歌词、壁纸模式暂不可用（macOS 实现差异）
- 仅测试 Apple Silicon (arm64)，Intel Mac 未验证
- 如本机存在 `ELECTRON_RUN_AS_NODE=1` 环境变量，启动脚本会自动清除

## 🛠 开发

```bash
npm install
npm start                          # 开发模式
npm run build:mac                  # 构建 DMG
```

## 📄 许可

本项目代码基底来自 [XxHuberrr/Mineradio](https://github.com/XxHuberrr/Mineradio) v1.1.1，沿用其 [GPL-3.0](./LICENSE) 许可证。

Copyright (C) 2026 XxHuberrr

---

*yev04184-ux · 自 2026-06 起维护*
