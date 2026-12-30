<div align="center">

<img src="assets/icons/logo.svg" alt="Linyaps App Store Community Edition Logo" width="96" height="96" />

# Linyaps App Store Community Edition

**A modern, fast Linux desktop app store for Linyaps (Linglong) packages**

Built with Flutter for Linux desktops. Discover 6,800+ Linyaps apps, install, batch-update, uninstall with private data cleanup, and manage local apps, favorites, and disk dependencies — natively supporting `amd64`, `arm64`, and `loong64` across major Linux distributions.

[简体中文](README.md) | **English**

[![GitHub Release](https://img.shields.io/github/v/release/HanHan666666/flutter-linglong-store?label=Release&color=1677ff)](https://github.com/HanHan666666/flutter-linglong-store/releases/latest)
[![GitHub Downloads](https://img.shields.io/github/downloads/HanHan666666/flutter-linglong-store/total?label=Downloads&color=00b96b)](https://github.com/HanHan666666/flutter-linglong-store/releases)
[![CI](https://github.com/HanHan666666/flutter-linglong-store/actions/workflows/ci.yml/badge.svg)](https://github.com/HanHan666666/flutter-linglong-store/actions/workflows/ci.yml)
[![Platform](https://img.shields.io/badge/Linux-amd64%20%7C%20arm64%20%7C%20loong64-FCC624.svg?logo=linux&logoColor=black)](https://github.com/HanHan666666/flutter-linglong-store/releases/latest)
[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B.svg?logo=flutter)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MITNC--1.0-red.svg)](LICENSE)

[View on Trendshift](https://trendshift.io/repositories/437083)

<br />

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/screenshots/home-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/images/screenshots/home-en-light.png">
  <img alt="Linyaps App Store Community Edition Home Screenshot (Light and Dark Themes)" src="docs/images/screenshots/home-en-light.png" width="100%">
</picture>

</div>

---

## What is Linyaps App Store?

**Linyaps App Store Community Edition** (玲珑应用商店社区版) is a community-driven Linux desktop software center built by the deepin **[Linyaps Simple Store SIG](https://linyaps.org.cn/linyaps-store-sig)** for the **[Linyaps (Linglong)](https://linyaps.org.cn/)** cross-distro sandboxed application ecosystem.

Whether you run **deepin, UOS, Debian, Ubuntu, Fedora, Arch Linux**, or another Linux distribution with Linyaps support, this app gives you a clean, responsive graphical storefront to browse, install, update, and manage thousands of Linux desktop applications without touching `ll-cli` commands.

## Screenshots

<table>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/all-apps-en-dark.png" alt="Linyaps App Store All Apps and Categories in Dark Mode" width="100%" />
      <br />
      <sub><b>All Apps & Categories</b> (Dark Mode · 6,800+ Linyaps apps)</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/app-detail-en-light.png" alt="Linyaps App Store App Details, Metadata, and Space Analysis" width="100%" />
      <br />
      <sub><b>App Details</b> (Version/size/arch metadata, favorites, space & dependencies)</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/my-apps-en-light.png" alt="Linyaps App Store My Apps, Favorites, and Running Processes" width="100%" />
      <br />
      <sub><b>Local App Management</b> (Installed apps, local favorites, running Linyaps processes)</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/screenshots/update-en-light.png" alt="Linyaps App Store Batch Updates and Version Comparison" width="100%" />
      <br />
      <sub><b>Update Manager</b> (Version diff, ignore updates, one-click Update All & deps-only upgrade)</sub>
    </td>
  </tr>
</table>

## Key Features

- **Effortless App Discovery**: Curated recommendations, rankings, multi-category browsing, and keyword/tag search. You can explore the full store catalog even before installing the Linyaps runtime.
- **Complete App Lifecycle Management**:
  - Install, update, launch, create desktop shortcuts, and uninstall apps — with **private app data preview and optional cleanup** on uninstall.
  - Batch **Update All**, ignore specific app updates, and optional **dependencies-only upgrades** (`upgrade --deps-only`, requires `ll-cli >= 1.11.0`).
  - Built-in download/task queue with crash recovery and a Polkit privileged helper to minimize repeated password prompts.
- **Local Control & Insights**:
  - Manage installed apps, **local Favorites** (via detail star button or card right-click menu), and active **Linyaps processes** in one place.
  - Inspect per-app disk usage & dependency graphs, switch repository mirror regions, and auto-prune unused dependencies.
- **Modern Desktop UX & Low Memory Footprint**:
  - Light / Dark / System theme modes, desktop accent color integration, and font scaling.
  - Tuned Linux native memory allocation and rendering policies for smooth performance with lower RAM usage.
  - Localized into **10 languages**, including full Arabic RTL layout support.
- **Cross-Distro & Multi-Architecture**: Official prebuilt releases for `amd64 (x86_64)`, `arm64 (aarch64)`, and `loong64 (LoongArch)` in `DEB`, `RPM`, `AppImage`, `AUR`, `Fedora Copr`, and portable `.tar.gz` formats.

## Download & Installation

> Want to use Linyaps App Store right away? Download a prebuilt package below — no need to compile from source.
> Browsing the catalog works out of the box; installing, updating, or uninstalling apps requires the [Linyaps CLI (`ll-cli`)](https://linyaps.org.cn/guide/start/install.html) on your system.

### Stable Release (Recommended)

Latest version: [![GitHub Release](https://img.shields.io/github/v/release/HanHan666666/flutter-linglong-store?label=Latest)](https://github.com/HanHan666666/flutter-linglong-store/releases/latest)

| Distribution / Use Case | Recommended Package | Architectures |
|---|---|---|
| **Debian / Ubuntu / deepin / UOS** | Download `.deb` from [GitHub Releases](https://github.com/HanHan666666/flutter-linglong-store/releases/latest) | `amd64` / `arm64` / `loong64` |
| **Fedora / RHEL / openSUSE** | Download `.rpm` or build from source via [Fedora Copr](docs/44-copr-source-build-design.md) | `x86_64` / `aarch64` |
| **Arch Linux / Manjaro** | AUR: `paru -S linglong-store-bin` or `yay -S linglong-store-bin` | `x86_64` / `aarch64` |
| **Any Linux Distribution (AppImage)** | Download `.AppImage` (`chmod +x` and run) | `amd64` / `arm64` |
| **Any Linux Distribution (portable bundle)** | Download the portable `.tar.gz` bundle | `amd64` / `arm64` / `loong64` |

**Third-party community packaging**: Gentoo users can find `app-containers/linglong-store` in the [Gentoo-deepinDE DDE overlay](https://github.com/Gentoo-deepinDE/dde-overlay). The community provides a source-build recipe for v3.7.0 (`~amd64`, testing keyword). This package is maintained by a third party, not an official release of this project.

### Nightly Build (Daily)

Automatically built daily from `master` with the latest features and fixes, though **potentially unstable**. Nightly shares the installation path with the stable release and **the two cannot coexist** (uninstall the other channel first).

- **Download packages**: [GitHub Releases (Pre-releases)](https://github.com/HanHan666666/flutter-linglong-store/releases)
- **Arch Linux (AUR)**:
  ```bash
  paru -S linglong-store-nightly-bin
  # or yay -S linglong-store-nightly-bin
  ```

## Supported Languages

English · 简体中文 · 繁體中文 · 日本語 · 한국어 · Deutsch · Français · Español · Русский · العربية (RTL)

## Development & Building from Source

<details>
<summary>Click to expand local development, testing, and packaging commands</summary>

### Prerequisites

- **Flutter SDK** (latest stable 3.x) & **Dart SDK**
- **Linux desktop environment** (GTK 3 dev libraries, Clang/CMake/Ninja)
- **ll-cli** (optional, required for testing local package operations)

### Quick Start

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Freezed / Riverpod / Retrofit / l10n code
dart run build_runner build --delete-conflicting-outputs

# 3. Run in development mode
flutter run -d linux

# 4. Build Linux Release bundle
flutter build linux --release
```

### Verification & Tests

```bash
# Static analysis
flutter analyze

# Full unit & widget test suite
flutter test

# Localization & directional layout (RTL) gates
dart run build/scripts/verify_localization_resources.dart
dart run build/scripts/verify_directional_layout.dart

# Privileged helper C++ unit tests
bash build/scripts/test-privileged-helper.sh
```

### Packaging

```bash
# Build DEB / RPM / AppImage packages (after Release build)
bash build/scripts/package-deb.sh
bash build/scripts/package-rpm.sh
bash build/scripts/package-appimage.sh

# Build self-contained source archive for Fedora Copr (run update-version-files.sh first)
bash build/scripts/package-source-archive.sh --version <version>
```

</details>

## Architecture & Documentation

The codebase follows a clean layered architecture (`Presentation → Application → Domain ← Data ← Platform`):

- **Presentation**: Pages, responsive desktop widgets, and accessible UI primitives
- **Application**: Riverpod state providers and business coordinators (startup, install queue, update checks, favorites)
- **Domain**: Immutable Freezed models and repository interfaces
- **Data**: Store HTTP API & `ll-cli` repository implementations and output parsers
- **Platform**: Linux window management, single-instance lock, system accent color, Polkit privileged helper, and rendering policy

Further reading:
- [Engineering Guidelines (AGENTS.md)](AGENTS.md)
- [Architecture Overview](docs/02-flutter-architecture.md) · [UI Design Tokens](docs/03a-ui-design-tokens.md) · [Testing & Performance Spec](docs/06-testing-and-performance-spec.md)
- [Fedora Copr Source Build Guide](docs/44-copr-source-build-design.md) · [Changelog (CHANGELOG.md)](CHANGELOG.md)

## Contributing & Community

Contributions of all kinds — bug reports, feature ideas, translations, documentation, and pull requests — are warmly welcomed! See **[CONTRIBUTING.md](CONTRIBUTING.md)** to get started.

- **Community Forum**: [deepin Community Forum (bbs.deepin.org.cn)](https://bbs.deepin.org.cn)
- **Issues & Feature Requests**: [GitHub Issues](https://github.com/HanHan666666/flutter-linglong-store/issues)
- **Maintainers**: [deepin Community Linyaps Simple Store SIG](https://linyaps.org.cn/linyaps-store-sig)

## License

This project is source-available under the **[MIT + NO CLAUDE License (MITNC-1.0)](LICENSE)**. See Section 2 for restrictions on Anthropic and its affiliates.
