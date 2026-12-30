<div align="center">

<img src="assets/icons/logo.svg" alt="玲珑应用商店社区版 Logo" width="96" height="96" />

# 玲珑应用商店社区版 (Linyaps App Store)

**面向 Linux 桌面的现代化如意玲珑（Linyaps / Linglong）应用商店**

基于 Flutter 构建，聚合 6,800+ 如意玲珑应用，提供流畅的应用发现、一键安装、批量更新、本地管理与空间依赖分析体验，原生支持 `amd64` / `arm64` / `loong64` 架构及主流 Linux 发行版。

**简体中文** | [English](README_EN.md)

[![GitHub Release](https://img.shields.io/github/v/release/HanHan666666/flutter-linglong-store?label=Release&color=1677ff)](https://github.com/HanHan666666/flutter-linglong-store/releases/latest)
[![GitHub Downloads](https://img.shields.io/github/downloads/HanHan666666/flutter-linglong-store/total?label=Downloads&color=00b96b)](https://github.com/HanHan666666/flutter-linglong-store/releases)
[![CI](https://github.com/HanHan666666/flutter-linglong-store/actions/workflows/ci.yml/badge.svg)](https://github.com/HanHan666666/flutter-linglong-store/actions/workflows/ci.yml)
[![Platform](https://img.shields.io/badge/Linux-amd64%20%7C%20arm64%20%7C%20loong64-FCC624.svg?logo=linux&logoColor=black)](https://github.com/HanHan666666/flutter-linglong-store/releases/latest)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B.svg?logo=flutter)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](LICENSE)

[在 Trendshift 查看项目](https://trendshift.io/repositories/437083)

<br />

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/screenshots/home-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/screenshots/home-light.png">
  <img alt="玲珑应用商店社区版首页截图（支持浅色与深色模式）" src="docs/images/screenshots/home-light.png" width="100%">
</picture>

</div>

---

## 这是什么项目？

**玲珑应用商店社区版**（Linyaps App Store Community Edition）是由 deepin 社区 **[Linyaps Simple Store SIG](https://linyaps.org.cn/linyaps-store-sig)** 维护的第三方 Linux 桌面应用商店，专为 **[如意玲珑（Linyaps / Linglong）](https://linyaps.org.cn/)** 跨发行版沙箱应用生态打造。

无论你使用的是 **deepin、UOS、Debian、Ubuntu、Fedora、Arch Linux** 还是其他支持如意玲珑的 Linux 发行版，都可以通过本应用以图形化方式轻松浏览、搜索、安装、更新、卸载和管理数千款 Linux 桌面应用，无需记忆复杂的 `ll-cli` 命令行参数。

## 界面预览

<table>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/all-apps-dark.png" alt="玲珑应用商店全部应用与分类页面（深色模式）" width="100%" />
      <br />
      <sub><b>全部应用与多维分类</b>（深色主题 · 6,800+ 玲珑应用）</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/app-detail-light.png" alt="玲珑应用商店应用详情页与截图画廊" width="100%" />
      <br />
      <sub><b>应用详情页</b>（版本/大小/架构信息、截图画廊、收藏与操作栏）</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/my-apps-light.png" alt="玲珑应用商店我的应用、本地收藏与玲珑进程管理" width="100%" />
      <br />
      <sub><b>本地应用管理</b>（已安装应用、本地收藏夹、运行中的玲珑进程）</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/update-light.png" alt="玲珑应用商店应用更新管理与一键全部更新" width="100%" />
      <br />
      <sub><b>更新管理</b>（版本差异对比、忽略更新、一键全部更新与依赖更新）</sub>
    </td>
  </tr>
</table>

## 核心特性

- **丰富的应用发现**：提供推荐横幅、装机排行、多维分类筛选、关键词与标签搜索；即使本机尚未安装玲珑运行环境，也可直接进入商店浏览全部应用目录。
- **一站式应用管理**：
  - 支持应用安装、更新、启动、创建桌面快捷方式与卸载；卸载时支持**预览并可选清理应用私有数据**。
  - 支持单应用更新、一键全部更新、忽略指定版本更新，以及仅更新应用依赖（`upgrade --deps-only`，需 `ll-cli >= 1.11.0`）。
  - 内置下载任务队列管理、异常中断恢复与基于 Polkit 的特权代理，减少重复输入密码。
- **本地资产与空间掌控**：
  - **我的应用**集中管理已安装应用、**本地收藏夹**（支持详情页星标与卡片右键收藏）以及运行中的**玲珑进程**。
  - 支持查看应用磁盘空间占用与依赖关系，并支持仓库镜像源配置与自动清理闲置依赖。
- **现代化桌面体验与低内存开销**：
  - 支持浅色 / 深色 / 跟随系统主题、系统强调色适配与字体缩放。
  - 针对 Linux 桌面深度优化原生内存分配与渲染策略，兼顾流畅交互与较低内存占用。
  - 支持 **10 种语言**（含阿拉伯语 RTL 镜像布局）。
- **跨发行版与多架构支持**：原生提供 `amd64 (x86_64)`、`arm64 (aarch64)` 与 `loong64 (LoongArch)` 构建，覆盖 `DEB`、`RPM`、`AppImage`、`AUR`、`Fedora Copr` 与便携压缩包。

## 下载与安装

> 如果你只是想使用玲珑应用商店，直接下载预编译安装包即可，无需从源码构建。
> 浏览应用目录无需前置依赖；如需执行本机安装、更新与卸载，请确保系统已[安装如意玲珑环境（`ll-cli`）](https://linyaps.org.cn/guide/start/install.html)。

### 正式版（推荐）

最新版本：[![GitHub Release](https://img.shields.io/github/v/release/HanHan666666/flutter-linglong-store?label=Latest)](https://github.com/HanHan666666/flutter-linglong-store/releases/latest)

| 发行版 / 场景 | 推荐安装方式 | 支持架构 |
|---|---|---|
| **deepin / UOS / Debian / Ubuntu** | 从 [GitHub Releases](https://github.com/HanHan666666/flutter-linglong-store/releases/latest) 下载 `.deb` 包安装 | `amd64` / `arm64` / `loong64` |
| **Fedora / RHEL / openSUSE** | 下载 `.rpm` 包安装，或通过 [Fedora Copr 源码构建](docs/44-copr-source-build-design.md) | `x86_64` / `aarch64` |
| **Arch Linux / Manjaro** | AUR 安装：`paru -S linglong-store-bin` 或 `yay -S linglong-store-bin` | `x86_64` / `aarch64` |
| **通用 Linux 发行版（AppImage）** | 下载 `.AppImage`，赋予执行权限后直接运行 | `amd64` / `arm64` |
| **通用 Linux 发行版（便携包）** | 下载 `.tar.gz` 便携包 | `amd64` / `arm64` / `loong64` |

**第三方社区打包**：Gentoo 用户可参考 [Gentoo-deepinDE DDE overlay](https://github.com/Gentoo-deepinDE/dde-overlay) 中的 `app-containers/linglong-store`。该社区提供 v3.7.0 的源码构建配方（`~amd64`，测试标记），由第三方维护，非本项目官方发行包。

### Nightly 版（每日构建）

每天自动从 `master` 分支构建的尝鲜版本，包含最新功能与修复，但**可能不稳定**。Nightly 与正式版共用安装路径，**二者不可并存**（切换前请先卸载另一版本）。

- **下载安装包**：[GitHub Releases（Pre-release）](https://github.com/HanHan666666/flutter-linglong-store/releases)
- **Arch Linux (AUR)**：
  ```bash
  paru -S linglong-store-nightly-bin
  # 或 yay -S linglong-store-nightly-bin
  ```

## 支持的语言

简体中文 · 繁體中文 · English · 日本語 · 한국어 · Deutsch · Français · Español · Русский · العربية (RTL)

## 从源码构建与开发

<details>
<summary>点击展开本地开发、测试与打包命令</summary>

### 环境要求

- **Flutter SDK**（3.x 最新稳定版）与 **Dart SDK**
- **Linux 桌面环境**（GTK 3 开发依赖、Clang/CMake/Ninja）
- **ll-cli**（可选，用于联调本机应用安装/更新/卸载）

### 快速开始

```bash
# 1. 安装依赖
flutter pub get

# 2. 生成 Freezed / Riverpod / Retrofit / 国际化代码
dart run build_runner build --delete-conflicting-outputs

# 3. 启动开发调试
flutter run -d linux

# 4. 构建 Linux Release 版本
flutter build linux --release
```

### 常用校验命令

```bash
# 静态分析
flutter analyze

# 运行全部测试
flutter test

# 国际化与方向感知布局门禁
dart run build/scripts/verify_localization_resources.dart
dart run build/scripts/verify_directional_layout.dart

# 特权 helper 单元测试
bash build/scripts/test-privileged-helper.sh
```

### 本地打包

```bash
# DEB / RPM / AppImage 打包（需先完成 Release 构建）
bash build/scripts/package-deb.sh
bash build/scripts/package-rpm.sh
bash build/scripts/package-appimage.sh

# Fedora Copr 自包含源码归档（需先运行 update-version-files.sh 写入目标版本）
bash build/scripts/package-source-archive.sh --version <version>
```

</details>

## 项目架构与文档

项目采用清晰的分层架构（依赖方向：`Presentation → Application → Domain ← Data ← Platform`）：

- **Presentation**：页面、响应式桌面组件与无障碍交互封装
- **Application**：Riverpod 状态管理与业务编排（启动流程、安装队列、更新检测、收藏等）
- **Domain**：纯不可变数据模型与 Repository 抽象接口
- **Data**：商店 API / `ll-cli` 数据源实现与输出解析
- **Platform**：Linux 原生窗口管理、单实例控制、系统强调色、Polkit 特权 helper 与渲染策略

延伸阅读：
- [开发规范与工程指南 (AGENTS.md)](AGENTS.md)
- [架构设计](docs/02-flutter-architecture.md) · [UI 设计规范](docs/03a-ui-design-tokens.md) · [测试与性能规范](docs/06-testing-and-performance-spec.md)
- [Fedora Copr 源码构建指南](docs/44-copr-source-build-design.md) · [更新日志 (CHANGELOG.md)](CHANGELOG.md)

## 参与贡献与社区支持

欢迎提交 Issue、功能建议、多语言翻译改进或 Pull Request！完整协作规范请参阅 **[CONTRIBUTING.md](CONTRIBUTING.md)**。

- **社区讨论**：[deepin 深度社区论坛 (bbs.deepin.org.cn)](https://bbs.deepin.org.cn)
- **问题反馈与功能建议**：[GitHub Issues](https://github.com/HanHan666666/flutter-linglong-store/issues)
- **维护团队**：[deepin 社区 Linyaps Simple Store SIG](https://linyaps.org.cn/linyaps-store-sig)

## 许可证

本项目采用 **[MIT + NO CLAUDE 许可证（MITNC-1.0）](LICENSE)**，源码公开。第 2 条列出了针对 Anthropic 及其关联方的限制。
