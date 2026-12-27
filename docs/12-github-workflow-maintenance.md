# 12 GitHub Workflow Maintenance

## 目标

当前 GitHub Actions 采用四层结构：

- `ci.yml`
  - 仅用于 `pull_request` 轻量校验
- `nightly.yml`
  - 用于 nightly `amd64 + arm64` 主预发布
- `nightly-loong64.yml`
  - 用于在主 nightly 完成后异步补传 `loong64` 资产
- `release.yml`
  - 用于手动正式发版（`amd64 + arm64 + loong64(bundle/deb)`）

这四条工作流的职责必须保持分离，不要为了“少一个文件”把它们重新揉回一条 workflow。

## 职责边界

### `ci.yml`

用途：

- 快速反馈 PR 里的源码回归

保留内容：

- `flutter pub get`
- `build/scripts/verify-generated-sources.sh`
- `flutter analyze`
- `flutter test`
- `build/scripts/release-cli-smoke-test.sh`
- `build/scripts/nightly-cli-smoke-test.sh`

生成源码校验会重放 `build_runner` 和 Flutter l10n，并检查应用身份生成物。任何
生成文件的修改、删除或未跟踪新增都会使 CI 失败；禁止退回“只生成后继续执行”
的步骤，否则注解源码和已提交产物可以静默漂移。

禁止回加：

- `push` 触发
- Debian 10 打包链
- `package-smoke-test.sh`
- nightly / release 资产上传

### `nightly.yml`

用途：

- 每天固定生成一次最新 nightly `amd64 + arm64` 主预发布
- 接管完整 Linux packaging smoke test

触发：

- `schedule`
- `workflow_dispatch`

调度：

- GitHub Actions 使用 UTC
- 当前 nightly 调度为 `0 19 * * *`
- 这对应 `UTC+8` 每天 `03:00`

运行约束：

- 只允许默认分支真正发布 nightly
- 如果默认分支 `HEAD` 与当月 nightly prerelease 的 `Nightly source commit` 相同，则首轮执行跳过 prerelease；新月份即使源码 SHA 与上月相同也必须创建本月快照；`run_attempt > 1` 或手动 `force_aur_publish=true` 可复用当月资产补发 AUR
- 手动补发时可额外传 `aur_release_tag`，显式指定要复用的历史 nightly tag；这种恢复路径以该 tag 对应的 prerelease 为准，不要求它的 `Nightly source commit` 仍等于当前 `HEAD`
- 如果手动补发未传 `aur_release_tag`，workflow 只查看当前月份的 tag，不按 SHA 误选上月或历史日版
- `aur_release_tag` 指向的 prerelease 必须已经包含 `amd64 + arm64` nightly tarball 及其 `.asc`；对于历史单架构 nightly tag，当前策略是显式失败而不是回退发布一份缺失 arm64 的 Nightly AUR 元数据
- 无论补发的是当前还是历史 prerelease，`publish-aur-nightly` 都必须继续使用触发本次 workflow 的当前代码版本执行渲染、校验与发布脚本；只允许资产下载 URL 与版本标签指向历史 prerelease
- nightly 必须同时构建 `amd64` / `arm64`；`arm64` 优先走 `ubuntu-24.04-arm` 原生 runner，失败或取消时再回退到 QEMU
- nightly Release notes 必须通过 `build/scripts/generate-nightly-release-notes.sh` 生成，禁止再把 changelog / 下载说明 / metadata 直接内联写回 workflow heredoc
- nightly changelog 范围固定为“当前 HEAD 可达的最近正式版 tag → 当前 `source_commit`”，月内每天更新 Release body 时保留累计变化；没有可达正式版时直接报错
- nightly 发布说明由 Pi Agent 的 `deepseek-flash` 模型生成自由格式 Markdown 正文；模型可在工作区使用默认读写与 shell 工具，外层标题、下载、运行要求和哈希区块仍由脚本追加。GitHub Secret `DEEPSEEK_API_KEY` 缺失或模型调用失败时发布任务直接失败
- nightly 发布前必须基于最终签名后的发布资产追加 `SHA256 Hashes of the release artifacts` 段落，并同时产出 `hashes.sha256`；禁止在 prepare/build 阶段对未签名产物提前固化哈希
- nightly 的 build/sign/publish/AUR 阶段都必须消费合并后的多架构 artifact；不要再在签名后保留 `*-amd64` 这种误导性的单架构 artifact 名

### `nightly-loong64.yml`

用途：

- 在 `Nightly` workflow 成功完成后异步补传 `loong64` nightly 资产
- 对已有 nightly prerelease 刷新 `hashes.sha256` 与 release notes，不改动 AUR 主链

触发：

- `workflow_run`（来源：`Nightly`）
- `workflow_dispatch`

运行约束：

- 只允许补传当前已有的 nightly prerelease，定位依据优先级为：显式 `nightly_tag` 输入 → 月度 prerelease 中与 `workflow_run.head_sha` 对应的 `Nightly source commit` → 最新月度 prerelease；历史日版只能显式指定
- 自动 `workflow_run` 路径如果找不到与 `workflow_run.head_sha` 匹配的 nightly prerelease，必须直接 skip；不要回退去补丁最新一版无关 nightly
- 主发布与 Loong64 补传共用串行发布组；补传前再次核对 Release 的 `Nightly source commit`，旧任务不得覆盖同月较新构建
- `nightly-loong64.yml` 只允许构建 `bundle + deb`；当前禁止擅自扩到 `rpm` / `AppImage` / `AUR`
- Loong64 构建统一走 `build/scripts/build-loong64-in-container.sh`，使用外部 `Flutter-Dart-loong64/flutter-loong64-releases` SDK；不要复用 Debian 10 release image 试图硬做全格式 parity
- 默认 Loong64 Flutter SDK 当前固定为 `v3.46.0-1.0.pre-327`（`flutter-sdk-linux-loong64-3.46.0-1.0.pre-327-69c87127a40b.tar.xz`，native UOS 25 构建，Dart `3.13.0-edge.2ea45c8966a8`，Flutter/Engine revision `69c87127a40b5c0d735611f9026c3b16a2c02369`，release 2026-06-29）
- 2026-08-13 将默认锁定从 `v3.45.0-1.0.pre-198+debian13` 升级到 `v3.46.0-1.0.pre-327`（配合官方 Flutter 3.47.0 依赖整体升级）。**已验证通过**：`nightly-20260813` 的 loong64 构建（QEMU）成功，`flutter pub get` 正常（3.45 的 `native.git` 缺 `pkgs/data_assets` 问题在 3.46 已修复），`riverpod_generator 4.0.8` + freezed 4.0.0-dev.3 + analyzer 13.3 在龙芯上正常生成（未触发 `InvalidTypeException` 容错），bundle + deb 产物正常发布
- 2026-05-24 已验证 `v3.45.0-1.0.pre-198` 会在 `flutter pub get` 阶段因 `Flutter-Dart-loong64/native.git` 缺少 `pkgs/data_assets` 失败；在没有真实 workflow 验证前，不要仅因为它是 latest 就直接升级默认 SDK tag
- 2026-05-24 还确认 `v2026.05.20.1` 的 SDK tarball 本身不带可用 `.git` 仓库；`build/scripts/build-loong64-in-container.sh` 需要在容器里为解压后的 SDK 补一个最小本地 Git 仓库，否则 Flutter 启动脚本会在 `git rev-parse HEAD` 处报 `The Flutter directory is not a clone of the GitHub project`。注意 SDK 解压路径位于主仓库工作区内部，探测时必须校验 `git rev-parse --show-toplevel` 等于 `FLUTTER_ROOT`，不能只看 `git rev-parse HEAD`，否则会误命中父仓库 `.git`
- 2026-05-24 还确认给 SDK 补本地 git repo 后，需要同步把 `bin/cache/flutter_tools.stamp` 重写为当前本地 revision（外加 `FLUTTER_TOOL_ARGS`）；否则 Flutter 会把内置 snapshot 判成过期并尝试下载并不存在的上游 `Linux loong64 Dart SDK zip`
- nightly Loong64 发布前必须先下载当前 nightly release body 与资产，再通过 `build/scripts/augment-nightly-release-notes-loong64.sh` 补齐 `loong64` 下载项，并用 `build/scripts/append-release-asset-hashes.sh --replace-existing` 重写哈希段
- 如果当前 nightly prerelease 已同时包含 `linglong-store-<nightly_label>-linux-loong64.tar.gz`、对应 `.asc` 和 `linglong-store-<nightly_label>-loong64.deb`，且未显式 `force_rebuild`，则应直接 skip，而不是重复补传
- Loong64 nightly 当前是“慢链路补位”，它不能阻塞 `nightly.yml` 的主发布完成

### `release.yml`

用途：

- 正式发版：`amd64 + arm64` 全格式，外加 `loong64` 的 `bundle + deb`

保留内容：

- `workflow_dispatch`
- 版本解析
- 版本文件更新
- release commit
- 正式 tag
- `amd64` / `arm64` 资产发布

发布时序：

- `prepare-release` 只负责解析版本、生成版本化文件产物与 release notes，禁止在这里直接 `git push` 默认分支或创建正式 tag
- build/sign job 必须统一消费同一份 `release-version-files` 中间产物，保证构建内容与最终 release commit 完全一致
- 只有在正式构建与签名成功后，才允许进入独立的 `finalize-release-state` job 推送 release commit 并创建正式 tag
- `publish-release` 必须依赖 `finalize-release-state`，不要在 tag 尚未落库时抢先创建 GitHub Release
- 正式 release changelog 必须通过 `build/scripts/generate-changelog.sh` 自动解析“当前 `HEAD` 可达的最近一个稳定 semver tag → 当前源码”范围；如需临时覆盖起点，只能通过 `generate-changelog.sh <version> <start-ref>` 或仓库变量 `LINGLONG_RELEASE_NOTES_START_REF` 显式指定，禁止再在 workflow 或 prompt 里写死 `v3.0.*` 一类 tag 模式
- 正式 release 发布说明同样使用 Pi Agent 和 `deepseek-flash`；提示词只给总结范围与写作方向，由模型决定正文段落、标题及列表。UOS 商店说明提取正文到固定 `## Download` 区块之前，支持自由格式 Markdown
- release notes 的 `SHA256 Hashes of the release artifacts` 段落只能在 `publish-release` 下载最终签名资产后追加，并与同一份 `hashes.sha256` 一起发布，避免展示未签名产物的旧哈希
- `release.yml` 中的 Loong64 构建当前只允许发布 `linglong-store-<version>-linux-loong64.tar.gz` 与 `linglong-store_<version>_loong64.deb`；不要在没有验证上游工具链可用前擅自增加 Loong64 `AppImage`
- `sign-release` 上传 `signed-release-assets` 时只能匹配单层 `artifacts/*.tar.gz(.asc)/.deb/.rpm/.AppImage` 文件；不要对已 `merge-multiple` 的下载目录继续使用递归 `**`，否则 `.asc` 可能在 artifact 阶段被漏掉
- `sign-release` 生成 tarball 签名时同样只能遍历单层 `artifacts/*.tar.gz`；GitHub runner 默认 `globstar` 关闭，`**/*.tar.gz` 在平铺目录下不会命中任何文件，必须在签名步骤里显式校验 `*.tar.gz.asc` 已生成
- `publish-aur` 的 `Calculate checksums` 必须在缺少 tarball 或 `.tar.gz.asc` 时直接失败并给出明确错误，不能再让空输出拖到 `publish-aur.sh` 才暴露成缺失环境变量
- `publish-release` 下载 `signed-release-assets` 后必须先通过 `build/scripts/normalize-release-assets.sh` 规整为单层目录，再交给 `softprops/action-gh-release` 上传；不要直接依赖 artifact 下载后的原始目录层级做 glob 匹配，避免 `*.tar.gz.asc` 因路径结构变化漏传
- `update-uos-store` 需要先 checkout 到 `prepare-release.outputs.source_commit`，再下载 `signed-release-assets` 与 `release-notes`；`actions/checkout` 默认会清空工作目录，禁止把 checkout 放在 artifact 下载之后，否则会删除刚下载的 Debian 包导致 UOS 收包失败
- `update-uos-store` 继续只允许提交 `amd64 + arm64` 两个 deb；当 release 新增 Loong64 deb 时，必须显式按文件名筛选目标包，禁止再用“仓库里恰好只有两个 deb”这种脆弱假设
- `publish-aur` 继续只处理 `amd64 + arm64` tarball 与签名校验；禁止把 Loong64 资产误接入 AUR checksum/render/publish 链路

工具链约束：

- release workflow 不允许再通过 `/home/han/flutter` 之类维护者本机路径兜底 Flutter/Dart
- release CLI 统一优先走显式环境变量，其次走 runner `PATH` 或容器内标准路径

禁止混入：

- nightly tag
- nightly body metadata
- nightly skip 判断
- nightly 单架构逻辑

## Nightly 元数据规则

nightly 通过 `build/scripts/resolve-nightly-metadata.sh` 生成：

- `base_version`
- `nightly_date`
- `short_sha`
- `nightly_label`

当前 `nightly_label` 格式：

```text
<base_version>-nightly.<YYYYMMDD>+<short_sha>
```

示例：

```text
3.0.0-nightly.20260320+abc1234
```

`nightly_label` 用于：

- nightly Release 标题
- nightly 资产文件名
- nightly 发布元数据
- nightly 构建 job 名称

## Nightly 资产规则

nightly 的内部打包继续复用正式 semver 产物，然后由 `build/scripts/prepare-nightly-assets.sh` 重命名出对外下载文件。

当前输出命名：

- `linglong-store-<nightly_label>-linux-amd64.tar.gz`
- `linglong-store-<nightly_label>-linux-arm64.tar.gz`
- `linglong-store-<nightly_label>-amd64.deb`
- `linglong-store-<nightly_label>-arm64.deb`
- `linglong-store-<nightly_label>-x86_64.rpm`
- `linglong-store-<nightly_label>-aarch64.rpm`
- `linglong-store-<nightly_label>-amd64.AppImage`
- `linglong-store-<nightly_label>-arm64.AppImage`

注意：

- 当前实现只重命名对外下载文件
- 不在 nightly 阶段改写仓库版本源
- 如果后续要让 `.deb` / `.rpm` 内部包版本也具备 nightly 递增语义，需要单独扩展打包模板和版本映射，不要直接把显示标签硬塞进所有包管理器字段

## 签名规则

所有 nightly 和 release 构建的产物必须进行签名验证。

### 各格式签名机制

| 格式 | 签名方式 | 说明 |
|------|----------|------|
| **tar.gz** | 外部 `.asc` 文件 | tarball 本身无签名机制，必须通过独立的 PGP 签名文件验证 |
| **deb** | APT 仓库级签名 | 标准做法是签名仓库元数据（`Release`/`InRelease`），而非单个 `.deb` 文件 |
| **rpm** | 内嵌签名 | RPM 支持在包内嵌入 GPG 签名，用 `rpm -K` 验证 |

### tar.gz 签名

- 使用 GPG 生成 detached ASCII armor 签名
- 签名文件命名：`<file>.tar.gz` → `<file>.tar.gz.asc`
- 验证命令：`gpg --verify <file>.tar.gz.asc <file>.tar.gz`

### RPM 内嵌签名

RPM 包必须在构建后使用 `rpmsign` 添加内嵌 GPG 签名：

```bash
# 配置 ~/.rpmmacros
%_signature gpg
%_gpg_name <GPG_KEY_ID>
%_gpg_path $HOME/.gnupg
%__gpg /usr/bin/gpg
%_gpg_digest_algo sha256
%__gpg_sign_cmd %{__gpg} \
  --batch --no-verbose --no-armor --no-secmem-warning \
  --pinentry-mode loopback --passphrase-file %{_gpg_path}/rpm-gpg-passphrase \
  %{?_gpg_digest_algo:--digest-algo %{_gpg_digest_algo}} \
  --local-user "%{_gpg_name}" \
  --detach-sign --sign --output %{__signature_filename} %{__plaintext_filename}

# CI 无 TTY 时，先准备 passphrase 文件
printf '%s' "$GPG_PASSPHRASE" > ~/.gnupg/rpm-gpg-passphrase
chmod 600 ~/.gnupg/rpm-gpg-passphrase

# 签名前先确认 secret key 已导入
gpg --batch --list-secret-keys --keyid-format LONG "$GPG_KEY_ID"

# rpm -K 依赖 rpmdb keyring，还要额外导入公钥
gpg --batch --armor --export "$GPG_KEY_ID" > /tmp/rpm-signing-public-key.asc
rpm --import /tmp/rpm-signing-public-key.asc

# 签名
rpmsign --addsign package.rpm

# 验证
rpm -K package.rpm
```

签名后的 RPM 包可在任意支持 RPM 的系统上通过 `rpm -K` 验证完整性，无需额外下载签名文件。

注意：

- GitHub Actions / 容器里 `rpmsign` 没有可交互 TTY，禁止继续依赖 `echo "$GPG_PASSPHRASE" | rpmsign --addsign ...`
- 必须通过 `%__gpg_sign_cmd` 显式切到 `gpg --batch --pinentry-mode loopback --passphrase-file ...`

### 签名 Secrets

| Secret | 用途 |
|--------|------|
| `GPG_PRIVATE_KEY` | GPG 私钥（ASCII armor 格式） |
| `GPG_PASSPHRASE` | GPG 密码 |
| `GPG_KEY_ID` | 用于 RPM 宏配置和 AUR 发布 |

### 签名产物清单

**Nightly 构建：**
```
linglong-store-<label>-linux-amd64.tar.gz
linglong-store-<label>-linux-amd64.tar.gz.asc  ← PGP 签名
linglong-store-<label>-linux-arm64.tar.gz
linglong-store-<label>-linux-arm64.tar.gz.asc  ← PGP 签名
linglong-store-<label>-amd64.deb
linglong-store-<label>-arm64.deb
linglong-store-<label>-x86_64.rpm              ← 内嵌签名
linglong-store-<label>-aarch64.rpm             ← 内嵌签名
linglong-store-<label>-amd64.AppImage
linglong-store-<label>-arm64.AppImage
linglong-store-<label>-linux-loong64.tar.gz    ← 由 nightly-loong64.yml 异步补传
linglong-store-<label>-linux-loong64.tar.gz.asc
linglong-store-<label>-loong64.deb
hashes.sha256                                  ← GitHub Release 页面附带的 SHA256 汇总文件
```

**Release 构建：**
```
linglong-store-<version>-linux-amd64.tar.gz + .asc
linglong-store-<version>-linux-arm64.tar.gz + .asc
linglong-store-<version>-linux-loong64.tar.gz + .asc
linglong-store-<version>-amd64.deb
linglong-store-<version>-arm64.deb
linglong-store_<version>_loong64.deb
linglong-store-<version>-x86_64.rpm            ← 内嵌签名
linglong-store-<version>-aarch64.rpm           ← 内嵌签名
linglong-store-<version>-amd64.AppImage
linglong-store-<version>-arm64.AppImage
hashes.sha256                                  ← GitHub Release 页面附带的 SHA256 汇总文件
```

## Nightly Release 规则

nightly 从新规则生效后按北京时间月份维护 prerelease：

- tag: `nightly-<YYYYMM>`
- prerelease title 前缀: `Nightly Build`
- `prerelease: true`
- `latest: false`

当月有新提交时覆盖同一 tag 的 body 与资产；旧资产只在新资产成功上传后清理，最后才将 tag 指向当次源码。跨月创建新的 tag，上月最后一次成功发布保持为快照；若新月份尚无 tag，即使 SHA 未变也创建月度快照。已存在的 `nightly-<YYYYMMDD>` Release 与 tag 不迁移、不清理，自动查找也不能误选它们。AUR 手动恢复历史日版时须显式传入 `aur_release_tag`，渲染、校验和发布都沿用该原始 tag。

nightly release body 必须保留以下元数据行，供下次执行判断是否需要发布：

```text
Nightly source commit: <full_sha>
Nightly source date: <YYYYMMDD>
Nightly version label: <nightly_label>
```

如果这些元数据缺失，nightly 应按“无法确认已发布 SHA”处理，重新构建并重写 body，而不是静默跳过。

### Nightly 打包门禁

Nightly 的 packaging smoke test 用于保证已编译的 Flutter bundle 真正被组装成可发布的
DEB、RPM 和 AppImage；它不代替编译检查，只保护产物名称、包内路径、兼容入口和
XDG/AppStream 元数据等发布契约。PR 不运行这条重型链路，完整验证只放在
Nightly 和正式发布边界。

Gitea 镜像与 GitHub 共用 Debian 10 打包脚本。容器任务设置了
`GITEA_DOCKER_WORKSPACE` 时，脚本将 `GITHUB_WORKSPACE` 内的挂载源转换成
Docker 守护进程看到的路径；产物仍写回检出的工作区。此模式的默认缓存位于
`build/tmp/release-cache/`，自定义 `LINGLONG_RELEASE_CACHE_ROOT` 也须在任务
工作区内。GitHub Runner 和本机打包沿用原来的路径及缓存设置。

本地化元数据门禁必须遵守以下规则：

- Stable/Nightly 名称和摘要必须在每种 ARB 中保持渠道差异。
- 禁止通过英文 `Nightly` 的出现位置判断渠道，允许各语言使用完全本地化的表达。
- 最终 DEB 内的 canonical desktop、兼容 desktop 和 AppStream 文件必须与当次
  ARB 生成结果逐字节一致，防止打包阶段遗漏或换错元数据。

## Nightly AUR 规则

nightly 在 GitHub prerelease 发布成功后，必须继续执行 AUR 发布，当前目标仓库固定为 `linglong-store-nightly-bin`。

约束如下：

- `linglong-store-nightly-bin` 必须同时发布 `x86_64` / `aarch64`
- `linglong-store-nightly-bin` 必须声明 `conflicts=('linglong-store' 'linglong-store-bin')`，因为它复用稳定版安装路径，既要拦住稳定包名，也要拦住共享虚拟包名
- nightly AUR `pkgver` 必须把 `<base_version>-nightly.<YYYYMMDD>+<short_sha>` 归一成 `<base_version>_nightly.<YYYYMMDD>.<short_sha>`
- stable 与 nightly 的主 desktop ID 必须固定为
  `com.dongpl.linglong-store.v2.desktop`，并与 `G_APPLICATION_ID`、AppStream
  launchable 保持一致，保证系统通知身份稳定。
- nightly 仍需安装 `linglong-store-nightly.desktop`，但它只能作为
  `NoDisplay=true` 的 `x-scheme-handler/og` 兼容别名；用户可见名称必须带
  `Nightly`。
- `nightly.yml` 当前发布顺序固定为：生成并签名 nightly 资产 → 发布 GitHub prerelease → 发布 nightly AUR；不要把 AUR 发布提前到 prerelease 之前
- nightly AUR 的 checksum/render/validate/publish 必须同时消费 `amd64` / `arm64` tarball 与 `.asc`，禁止再把 arm64 当成 stable-only 逻辑
- Nightly 与正式 Release 的 AUR job 必须在宿主 runner 配置 Dart SDK；ARB/XDG 元数据由宿主统一渲染，再把生成物交给 Arch Linux 容器做 `makepkg` 校验。禁止在临时 Arch 容器里另行安装 Dart 或维护第二套元数据生成逻辑
- `render-packaging-templates.sh` 必须显式把 Dart 工具的资源根目录固定到主仓库；AUR 发布会在克隆目录内调用渲染器，禁止依赖调用方当前工作目录定位 `lib/core/i18n/l10n`
- `publish-aur.sh` 在宿主机没有 `makepkg` 时，必须通过临时 Arch 容器生成 `.SRCINFO`，不要假定 Ubuntu runner 自带 Arch 打包工具
- 容器兜底只允许在容器内部临时工作目录生成 `.SRCINFO` 后再拷回结果，禁止对挂载进来的宿主 AUR 仓库执行递归 `chown`

## Action 名称与版本展示

GitHub Actions 顶层 `run-name` 无法引用运行时求值得到的 nightly 版本输出，因此当前策略是分层展示：

- 顶层 `run-name`
  - `ci.yml`：固定展示 PR 校验
  - `nightly.yml`：仅区分 scheduled / manual
  - `nightly-loong64.yml`：仅区分 workflow_run / manual
  - `release.yml`：展示手动输入版本或 `auto`
- job 名称
  - nightly 的 build / publish job 展示真实 `nightly_label`
  - release 的 build / publish job 展示正式版本
- GitHub Release 标题
  - nightly / release 都要带版本标签

后续不要为了追求顶层 run title 的“绝对一致”去绕过 GitHub Actions 的表达式限制，优先保证 Release 页面、job 名称和资产文件名上的版本可见性。

## 本地维护命令

改 GitHub Actions 相关文件后，至少运行：

```bash
bash build/scripts/validate-release-workflow.sh
bash build/scripts/release-cli-smoke-test.sh
bash build/scripts/nightly-cli-smoke-test.sh
```

这三个命令分别保护：

- workflow 结构约束
- 正式 release 版本解析 / changelog CLI
- nightly 元数据与资产重命名辅助脚本

## 常见故障

### `validate-release-workflow.sh` 失败

优先检查：

- `ci.yml` 是否误把 `package-smoke-test.sh` 加回去了
- `nightly.yml` 是否丢了 `schedule` 或 `workflow_dispatch`
- `release.yml` 的 arm64 fallback 条件是否被改坏

### nightly 没有发布新版本

优先检查：

- 是否运行在默认分支
- 当前 `HEAD` 是否和 nightly body 中的 `Nightly source commit` 相同
- workflow 是否只是按预期 skip

### nightly 发布了，但下载文件名没有版本

优先检查：

- `build/scripts/prepare-nightly-assets.sh` 是否被绕过
- `nightly.yml` 上传的是否仍是原始 semver 输出目录

### 正式 release 名称没有版本上下文

优先检查：

- `release.yml` 的顶层 `run-name`
- `prepare-release` / `build-*` / `publish-release` job 名称

## 维护原则

- PR 校验求快，不求完整打包
- nightly 求“最新可安装快照”，不求历史归档
- 正式 release 求稳定、可追溯、双架构完整
- 任何时候都不要把 nightly 逻辑塞回 `release.yml`
