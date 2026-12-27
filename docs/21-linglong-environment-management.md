# 玲珑环境管理、修复与保存位置迁移

> 文档版本：1.6
> 更新日期：2026-10-11
> 适用范围：设置页「玲珑环境管理」入口、仓库管理、空间与依赖分析、环境修复、保存位置迁移

## 背景

项目已有启动期玲珑环境检测、自动安装、安装队列和废弃 base 清理能力，但运行期缺少集中诊断入口。用户遇到仓库配置错误、玲珑本地数据不可读、`/var/lib/linglong` 空间不足时，过去只能从安装失败日志里看到零散错误。

本功能在设置页新增「玲珑环境管理」入口，打开统一对话框，包含：

- 「环境分析」：展示 ll-cli、仓库、数据目录权限、磁盘、本地数据、运行中应用等诊断结果。
- 「仓库管理」：查看、添加、修改、删除仓库，设置默认仓库、优先级和镜像开关。
- 「保存位置」：按上游建议通过 systemd bind mount 迁移 `/var/lib/linglong`。
- 「空间分析」：ll-cli 1.14.0+ 按需读取全部本地模块四维占用；旧版与未知版本不展示。

## 参考依据

1. 远程 UOS 25 / Loong64 环境实测 `ll-cli 1.12.2` 支持 `repo add/remove/update/set-default/show/set-priority/enable-mirror/disable-mirror`。
2. `ll-cli --json repo show` 返回 `defaultRepo`、`repos`、`version`，可作为仓库列表首选解析来源；文本表格输出作为兜底。
3. 玲珑本地根目录为 `/var/lib/linglong`，本地数据仓库位于 `/var/lib/linglong/repo`。
4. OpenAtom-Linyaps/linyaps#1411 中上游维护者说明当前不支持直接自定义安装位置，推荐通过 systemd `.mount` 将目标目录 bind 到 `/var/lib/linglong`。
5. linyaps 1.13.0 源码中运行路径主要通过仓库初始化、仓库配置、`states.json`、refs/cache 以及 `/var/lib/linglong/layers/<commit>` checkout 目录支撑安装、列表和运行；源码未把底层完整性审计作为启动或运行前置条件。
6. 远程环境实测底层完整性审计可发现对象 checksum mismatch，但 `ll-cli --json repo show`、`ll-cli --json list` 和 `ll-cli --json ps` 仍可正常执行。UI 默认健康结论必须以 linyaps 自身运行路径为准，不能仅凭底层审计非零码展示笼统运行异常。
7. 远程 Loong64 环境实测 `ll-package-manager` 以 `deepin-linglong:deepin-linglong` 运行；当 `/var/lib/linglong/.version`、`states.json`、`repo`、`layers`、`entries`、`merged` 被 root 接管时，会出现 `couldn't open "/var/lib/linglong/.version"`、`ostree_repo_pull_with_options [code 14]: mkdirat: 权限不够`、`failed to create layer dir ... 权限不够` 等错误。环境管理必须把这类问题识别为“玲珑数据目录权限异常”，不能混同为本地数据仓库完整性异常。
8. linyaps 1.13.0 的 `OSTreeRepo::fetchRefMetaData()` 会使用 `OSTREE_REPO_PULL_FLAGS_COMMIT_ONLY` 或 `/info.json` subdir pull，因此普通 `.commitpartial` 或 `partial commits not verified` 不能直接等同于仓库损坏。
9. 底层仓库 `.commitpartial` 内容为 `f` 时表示完整性审计截断后的 partial，后续修复命令会以 `partial commits from fsck-detected corruption` 返回错误。远程 Loong64 环境和本机干净 `bare-user-only` 仓库对照验证显示，部分 `stable` loong64 ref 重新拉取后仍会出现 `Corrupted file object; checksum expected=... actual=...`，这类结果应提示上游仓库数据或 linyaps 本地存储模式兼容风险，不能继续伪装成已修复。

## 实现边界

- 不新增“任意配置玲珑安装目录”的业务语义。
- 不把仓库源重新变成商店业务配置；后端接口仍使用 `AppConfig.defaultStoreRepoName`。
- 不直接修改玲珑内部数据库。
- 不在页面或 Provider 中散写 `ll-cli repo`、本地数据修复、`pkexec`、`rsync`、`systemctl` 命令。
- 不静默执行数据目录权限修复、本地数据修复或保存位置迁移，所有副作用操作必须由用户确认。
- 不在安装/更新队列仍有活跃任务或玲珑应用仍在运行时迁移保存位置。

## 分层契约

### Domain

- `LinglongRepositoryConfig`：仓库配置版本、默认仓库、仓库列表。
- `LinglongRepoInfo`：单个仓库的 `name/url/alias/priority/isDefault/isMirrorEnabled/region`；镜像开关与地区允许未知，文本回退不等于镜像关闭。
- `LinglongEnvironmentAnalysis`：环境检测结果、数据目录权限、存储信息、本地数据检查、问题列表、运行中应用数量。
- `LinglongDataPermissionCheckResult`：`/var/lib/linglong` 关键目录和状态文件是否由玲珑服务用户持有，并具备 owner 写权限。
- `LinglongEnvironmentIssue`：问题 code、严重级别、标题、说明、诊断详情和可执行修复动作。
- `LinglongStorageInfo`：根目录、文件系统、挂载源、容量、已用、可用、使用率、bind mount 状态。
- `LinglongEnvironmentRepairResult`：修复动作、成功状态、展示消息、日志路径和截断输出。

### Data / Platform

`LinglongRepositoryManagementRepository` 是仓库管理唯一抽象，当前由 `LinglongCliRepositoryImpl` 实现。所有 `ll-cli repo ...` 调用必须收敛到这一层：

- `getRepositoryConfig()`
- `addRepository(name, url, alias)`
- `updateRepository(aliasOrName, url)`
- `removeRepository(aliasOrName)`
- `setDefaultRepository(aliasOrName)`
- `setRepositoryPriority(aliasOrName, priority)`
- `setRepositoryMirror(aliasOrName, enabled, region)`：关闭不发送地区，自动地区省略 `--region`，重新启用显式传入已记住的地区。

解析策略：

- 优先执行 `ll-cli --json repo show`。
- JSON 失败时执行 `ll-cli repo show`，去除 ANSI 控制符后解析 `Default:` 与表格行。
- 命令失败文案优先使用 `stderr`，为空时回退 `stdout`。

`LinglongEnvironmentManagementService` 负责非仓库管理的系统诊断和受控特权修复：

- 聚合现有 `LinglongEnvironmentService.checkEnvironment()`。
- 执行 `ll-cli --json ps` 统计运行中玲珑应用。
- 执行 `stat -c %U:%G:%a:%n` 检查 `/var/lib/linglong`、`.version`、`config.yaml`、`states.json`、`repo`、`layers`、`entries`、`merged` 的属主和 owner 写权限。
- 执行 `df -PB1 /var/lib/linglong` 读取空间。
- 执行 `findmnt --json /var/lib/linglong` 读取挂载状态。
- 执行 `ll-cli --json list` 做 linyaps 本地数据读取能力检查。
- 默认环境分析不执行底层完整性审计，避免把不影响 linyaps 运行路径的审计差异误报为基础环境异常。
- 通过受控特权命令执行玲珑本地数据修复，底层命令细节只进入日志和高级诊断。
- 通过 `pkexec bash <temp-script>` 执行数据目录权限修复脚本。
- 通过 `pkexec bash <temp-script>` 执行保存位置迁移脚本。
- 修复与迁移日志写入 XDG logs 目录；UI 只展示截断摘要。

`CliOutputParser` 只解析 `ll-cli --json` 结构化输出：

- 已安装列表统一来自 `ll-cli list --json` 或 `ll-cli list --json --type=all`，只接受顶层 JSON 数组。
- 运行中进程统一来自 `ll-cli --json ps`，只接受 JSON 数组或 `apps/processes/data` 包裹的 JSON 列表；linyaps 1.12.2 的 `id/package/pid` 形态中，`id` 是容器 ID，`package` 形如 `main:appId/version/arch`，需要从 `package` 提取 `appId`。
- 版本搜索统一来自 `ll-cli search <appId> --json`，按仓库名分组的 JSON 对象需要把父级仓库名写入 `repoName`。
- 安装/更新进度只由 `install/upgrade --json` 的 JSON line 驱动状态机；非 JSON 行仅保留为原始日志，不再推断下载、安装、完成或失败状态。
- 禁止在 `CliOutputParser` 中重新添加文本表格、冒号键值或安装进度纯文本兜底；需要兼容新字段时应先用真实 `ll-cli --json` 输出补充测试。

### Application

`linglongEnvironmentManagementProvider` 是 UI 唯一状态编排入口：

- `load()` 同时加载环境分析和仓库配置。
- 仓库写操作成功后刷新仓库配置。
- 镜像写入后必须回读并确认配置；回读失败或与目标状态不符时不能提示已成功切换。
- 数据目录权限修复后重新执行完整分析。
- 本地数据修复后重新执行完整分析。
- 保存位置迁移前读取 `installQueueProvider`，只要当前任务或等待队列仍存在，就直接返回失败结果，不进入特权脚本。

### Presentation

`LinglongEnvironmentManagementDialog` 是统一对话框：

- Tab 1：环境分析。
- Tab 2：仓库管理。
- Tab 3：保存位置。
- Tab 4：空间分析，仅 ll-cli 1.14.0+ 展示；隐藏或预构建页签不得自动扫描。

## ll-cli 1.14 新能力

源码依据为 `/home/han/code/linyaps` 的 `0fee1e07d6b465ed3259822538189f2c5ecccae6`，已对照 `1.13.0` 与 `1.14.0` 正式标签确认。能力由启动检测中的 CLI 版本集中派生，不以商店版本、发行版或上游 HEAD 的项目版本推断。低版、未知及 `1.14.0` 预发布版本隐藏空间/依赖分析、清理偏好、镜像地区入口，也不发送新增参数；已有镜像开关保留。

### 自动清理策略

设置页「自动清理闲置依赖」默认开启，持久化键为 `setting_auto_prune_dependencies`。关闭后，支持的新 CLI 在安装、升级和卸载命令中追加 `--no-auto-prune`。安装/更新任务入队时冻结该策略，批次共用同一快照，人工重试保持原策略；旧任务缺少字段默认 false。执行前再校验当前 CLI 能力，避免恢复任务时遇到降级。卸载复用统一服务，特权 helper 只接收类型化可选布尔字段，默认 false 时不改变旧协议。

该参数仅跳过未使用依赖清理，不能保证保留历史应用版本，也不跳过普通不可达 OSTree 对象回收。上游清理失败只记录日志，操作成功并不意味着可以展示精确回收字节数。应用操作成功、手动清理成功以及存储修复/迁移成功后使分析缓存失效，失效不主动启动扫描。

### 空间与依赖口径

分析独立只读 Repository 复用现有执行器，JSON 在后台 isolate 解析。空间只执行 `ll-cli --json analyze size`，上游不支持应用参数；详情页按真实本地版本/渠道筛选全局快照，CLI 未提供架构统计时不伪造精确架构占用。依赖查询执行 `ll-cli --json analyze depends <真实本地reference>`，树保持 `base → runtime → app` 方向，扩展挂在所属节点，不把应用子节点当成基础依赖。

- 独占：仅一个模块使用的 inode 数据块。
- 共享：共享块在每个模块内完整计入，不能跨模块直接累加去重。
- 逻辑：独占 + 共享，上游采用 `st_blocks * 512`，不是文件长度。
- 实际：共享块在模块间分摊后的估算占用，不承诺等于卸载释放量。
- 模块去重总量与整个仓库占用直接读取各自上游字段，不以行分摊值求和代替，也不将二者差额标为可清理空间。

仅用户打开活动页签或点击刷新时读取，五分钟缓存与并发请求合并，刷新期间保留原结果；搜索/排序只处理内存快照，不重新调用 CLI。失败保留完整可复制诊断与重试，长列表使用 builder，详情入口仅为真实已安装应用展示。

#### 应用详情中的空间与依赖

应用信息末尾提供整行入口。打开后，标题区展示本机应用名称和已安装版本，复用详情页的图标。窄窗口优先保留版本号。悬停版本可查看完整标识，复制按钮复制完整标识。存在多个本地版本时可从菜单切换，商店当前展示的版本不参与筛选。

- **空间占用**默认打开，每个模块先展示预估磁盘占用，再列出独占空间、共享空间和逻辑大小。四项统计存在重叠，不做堆叠图，也不跨模块求和。分摊提示在列表末尾展示一次。
- 单模块直接展示明细。多模块支持按模块名、包名或应用名称搜索，按大小或名称排序。工具栏是否出现取决于当前安装身份匹配的模块总数，搜索无结果时仍可修改条件。切换安装身份清空旧筛选。环境管理的全局列表始终保留搜索和排序。
- **运行环境**按原树顺序展示节点和连线，常见类型显示本地化名称，悬停可查原始类型，未知类型保留原文。节点的完整标识可选中复制。缩进最多五层，更深的节点仍保留。
- 刷新只作用于当前页签。单模块和常见的三层依赖共用相同的最小高度，长内容在正文内滚动。页签选中块和悬停反馈共用 4 像素内缩与 8 像素圆角，点击区域保持 48 像素高。主容量数字使用 32 号字，单位使用 20 号字并共用基线。页签动画尊重系统减少动画设置，RTL 下镜像布局并保持包标识与容量单位的阅读顺序。

### 镜像地区

地区选择提供自动、CN、US、EU 和安全自定义代码。这些选项是快捷填写，不是上游保证可用地区列表。自定义拒绝空白、URL 分隔符等不安全字符；地区不修改仓库元数据 URL，仅用于上游内容下载镜像选择，不承诺最快或失败自动回源。

`mirror_enabled` 与 `region` 为可选 JSON 字段，缺失保持未知。禁用镜像保留地区，重新启用显式传回旧地区；选择自动时不发送 `--region`，由上游清除已存地区。界面沿用 AppAnchoredMenu、项目无障碍控件及方向感知布局，不增加平台通道或页面 Shell 调用。

写入成功但严格回读失败时，整个旧快照的镜像信息均标记为未知，暂时禁止保留式开关，避免连续操作把旧地区覆盖回系统。用户可刷新确认，或在地区菜单中显式选择目标；无开关证据且无地区字段时不误标为自动。自定义表单只使用确认值预填，输入资源由弹窗组件拥有直到退场结束。

验收已通过全量 Flutter 测试（1316 项通过、11 项跳过）、静态分析、方向布局门禁、Linux Release 构建和 helper 75 项检查。本机 ll-cli 1.14.0 的真实仓库、空间与依赖只读输出已验证；未对开发机执行真实配置写入或清理，下载加速效果和 Profile 性能指标不在本轮自动化验收结论内。

完整设计与验收清单见 `docs/superpowers/specs/2026-10-11-ll-cli-1-14-features-design.md` 和 `docs/superpowers/plans/2026-10-11-ll-cli-1-14-features.md`。

设置页入口位于「商店选项」卡片：

- 标题：`玲珑环境管理`
- 副标题：`分析环境、管理仓库、修复基础环境和移动保存位置`
- 图标：`Icons.health_and_safety_outlined`

## 环境分析规则

当前分析项：

1. `ll-cli` 可用性、版本、仓库状态。
2. 仓库是否已配置。
3. `/var/lib/linglong` 所在文件系统容量、已用、可用和使用率。
4. `/var/lib/linglong` 是否处于 bind mount。
5. `/var/lib/linglong` 关键目录和状态文件是否由 `deepin-linglong:deepin-linglong` 持有，并具备 owner 写权限。
6. `ll-cli --json list` 是否能按 linyaps 运行路径读取本地应用数据。
7. `ll-cli --json ps` 是否存在运行中应用。

数据目录权限状态模型：

- `isAvailable=false`：无法执行 `stat` 或读取权限信息，展示“玲珑数据目录权限异常”错误，并保留原始输出。
- `isOk=false`：关键路径不是 `deepin-linglong:deepin-linglong`，或 owner 不具备写权限，展示“玲珑数据目录权限异常”错误，并列出异常路径。
- `isOk=true`：关键路径属主和 owner 写权限符合玲珑服务运行要求。

本地数据状态模型：

- `isAvailable=false`：无法执行 `ll-cli --json list`，展示“玲珑本地数据检测失败”。
- `isOk=false`：`ll-cli --json list` 返回失败，展示“玲珑本地数据不可用”，并保留原始输出。
- `isOk=true`：linyaps 能按运行路径读取本地应用数据，展示“正常”。
- `hasIntegrityWarning` 是历史字段，默认环境分析不再设置；底层审计详情只写入修复日志或高级诊断，不作为用户侧主健康状态。

问题 code：

- `llCliUnavailable`
- `repositoryNotConfigured`
- `linglongDataPermissionAbnormal`
- `ostreeToolUnavailable`
- `ostreeRepositoryCorrupted`
- `storageNearlyFull`
- `runningAppsBlockStorageMove`

严重级别：

- `error`：缺少可用 ll-cli、仓库未配置、玲珑数据目录权限异常、本地应用数据不可读、空间严重不足。
- `warning`：空间偏高、有运行中应用阻断迁移。
- `info`：保留给后续状态说明。

## 修复动作

### 刷新仓库配置

仓库配置异常时，环境分析页提供跳转或刷新入口；真实仓库增删改在「仓库管理」页完成。

### 修复玲珑数据目录权限

默认只分析，不自动修复。用户点击修复并确认后执行受控脚本：

```bash
pkexec bash <linglong-permission-repair-temp-script>
```

检查范围：

- `/var/lib/linglong`
- `/var/lib/linglong/.version`
- `/var/lib/linglong/config.yaml`
- `/var/lib/linglong/states.json`
- `/var/lib/linglong/repo`
- `/var/lib/linglong/layers`
- `/var/lib/linglong/entries`
- `/var/lib/linglong/merged`

修复规则：

- 修复目标属主固定为 `deepin-linglong:deepin-linglong`，与 `ll-package-manager` 服务运行身份一致。
- `.version`、`config.yaml`、`states.json` 只处理文件属主并确保 owner 可读写。
- `repo`、`layers`、`entries`、`merged` 递归恢复属主，并确保目录 owner 可进入和写入。
- 修复前停止 `org.deepin.linglong.PackageManager.service`，修复后执行 `systemctl reset-failed` 与 `systemctl restart`。
- 修复后执行 `ll-cli --json repo show` 验证 package-manager 能正常读取仓库配置。
- 脚本必须写完整日志；UI 只展示截断输出。
- 修复后自动重新执行环境分析。

该动作不能替代本地数据对象修复，也不能删除问题对象；它只处理服务用户无法读写本地数据树导致的权限类故障。

### 修复玲珑本地数据

默认分析不主动执行该动作。用户点击修复并确认后，服务层执行受控特权命令，当前底层实现为：

```bash
pkexec ostree fsck --repo=/var/lib/linglong/repo --all --delete
```

要求：

- 必须显示风险说明。
- 必须写完整日志。
- UI 只展示截断输出。
- 修复后自动重新执行环境分析。

该命令会清理明确存在问题的对象，后续安装或更新可重新拉取缺失内容。这个动作不能静默执行，也不能在用户侧描述为默认环境健康检查。

底层修复工具兼容规则：

- 优先执行 `pkexec ostree fsck --repo=/var/lib/linglong/repo --all --delete`。
- 如果输出明确表示当前系统组件不支持 `--all`，降级重试 `pkexec ostree fsck --repo=/var/lib/linglong/repo --delete`，并继续写入同一个日志文件。
- 如果输出明确表示当前系统组件不支持 `--delete`，不能退化成只检查命令，也不能提示修复成功；必须告知用户当前组件无法自动清理问题对象，需要升级系统相关组件或使用发行版工具处理。
- 普通 `partial commits not verified` 可能来自 linyaps 元数据/子路径拉取；只有同时出现 `fsck-detected corruption`，或 `.commitpartial` marker 内容为 `f`，才进入损坏修复后续流程。
- 新版底层工具可能在删除问题对象后输出 `partial commits from fsck-detected corruption` 并以非零码退出；部分版本会先输出 `Marking commit as partial` 和 `Repository corruption encountered`，不会继续走到 `fsck-detected corruption` 汇总错误。两类结果都表示需要进入 partial 后续流程。服务层必须追加执行受控 `pkexec bash` 脚本：扫描 `/var/lib/linglong/repo/state/*.commitpartial`，只选择 marker 内容为 `f` 且能映射到本地 ref 的记录，使用仓库 ref 中的 remote 重新拉取受影响 ref，然后再次复验。
- 重新拉取必须尽量以 `deepin-linglong` 用户执行，避免 root 拉取后再次制造数据目录权限问题；如果系统缺少 `runuser` 或服务用户不存在，脚本可回退为当前特权上下文执行，但日志必须保留完整命令输出。
- 复验通过时才能提示修复成功；复验仍出现 `Corrupted file object`、`checksum expected=... actual=...` 或其他 corruption 时，必须提示“重新拉取后复验仍未通过”，并说明可能需要上游仓库数据或 linyaps 本地存储兼容性修复。
- partial commit 数量优先从底层输出中提取，例如 `32 partial commits not verified` 展示为“32 个 partial commits”。完整输出仍以日志文件为准。

## 保存位置迁移

### 上游方案

遵循 OpenAtom-Linyaps/linyaps#1411 的 systemd bind mount 方案：

```ini
[Unit]
Description=Bind for linglong root dir

[Mount]
What=/data/linglong
Where=/var/lib/linglong
Options=bind

[Install]
WantedBy=multi-user.target
```

本项目固定使用 `var-lib-linglong.mount`，目标是把目标目录挂载到 `/var/lib/linglong`，而不是创建新的玲珑安装目录配置。

### 前置校验

执行迁移前必须满足：

- 目标路径必须是绝对路径。
- 目标路径不能是 `/`、`/var`、`/var/lib`、`/var/lib/linglong`。
- 目标路径不能位于 `/var/lib/linglong` 内部。
- 目标路径不能包含换行。
- `ll-cli --json ps` 没有运行中应用。
- `installQueueProvider` 没有当前任务或等待任务。
- 当前 `/var/lib/linglong` 不是已存在的 bind mount。
- 目标所在文件系统可用空间必须大于当前已用空间，并额外保留安全余量。

### 执行脚本

通过 `pkexec bash <temp-script>` 执行受控脚本：

1. `set -euo pipefail`。
2. 再次检查 `ll-cli --json ps`，避免确认后有新应用启动。
3. 创建源目录和目标目录。
4. 优先使用 `rsync -aHAX --numeric-ids "$SRC"/ "$DST"/` 复制数据，缺少 `rsync` 时回退 `cp -a`。
5. 校验目标目录存在 `repo/config`。
6. 复制源目录属主和权限到目标目录。
7. 写入 `/etc/systemd/system/var-lib-linglong.mount`。
8. 将旧 `/var/lib/linglong` 移动为 `/var/lib/linglong.backup-YYYYmmdd-HHMMSS`。
9. 重新创建空的 `/var/lib/linglong` 挂载点。
10. `systemctl daemon-reload`。
11. `systemctl enable --now var-lib-linglong.mount`。
12. `findmnt /var/lib/linglong` 验证挂载。
13. 若存在底层仓库工具，执行只读校验做迁移后校验。
14. 输出旧目录备份路径。

脚本带 `ERR` trap：如果挂载前失败，会尝试把备份目录恢复回 `/var/lib/linglong`。挂载成功后的只读校验失败会保留挂载状态和备份路径，便于用户查看日志后人工处理。

### 备份清理

迁移不会自动删除 `/var/lib/linglong.backup-*`。这是为了避免迁移后立即丢失回滚数据。UI 会展示执行输出和日志路径，用户确认新挂载可用后，再手动清理旧备份释放原分区空间。

## UI 行为

### 环境分析

- 顶部展示 ll-cli 版本、运行中应用数量、空间使用率、本地数据状态；本地数据只区分“正常”“不可用”“检测失败”等 linyaps 运行路径状态。
- 数据目录权限异常必须在环境分析问题列表中展示，修复入口和本地数据修复入口同级，不进入保存位置 Tab。
- 问题按严重程度排序展示。
- 每个问题展示标题、描述、原始诊断详情和可执行动作。
- 修复按钮必须先弹出确认对话框。

### 仓库管理

- 顶部展示默认仓库。
- 仓库列表展示名称、别名、URL、优先级、默认/镜像状态。
- 每行支持修改地址、设为默认、设置优先级、启用/禁用镜像、删除。
- 添加/修改表单校验仓库名称、URL 和优先级。

### 保存位置

- 展示当前根目录、挂载源、容量、已用、可用和使用率。
- 展示运行中应用数量和迁移风险说明。
- 目标路径默认填 `/data/linglong`。
- 执行迁移前二次确认。
- 执行后展示结果、截断输出和日志目录入口。

## 应用私有数据与卸载残留清理（#39）

### 数据边界与安全约束

- 仅允许以普通用户身份访问当前用户真实 `$HOME/.linglong/<appId>/{cache,config,state,data}` 四个明确私有目录，绝不使用 root 权限，不扫描宿主机 `~/.config` / `~/.cache` / `~/.local/share` 模糊匹配路径，也不触碰 `~/.linglong/<appId>/private` 与 `app.yaml`。
- 原生 Linux 通道 `linglong_store/app_data`（`linux/runner/app_data.cc`、`linux/runner/app_data_channel.cc`）通过 `openat2(RESOLVE_BENEATH | RESOLVE_NO_SYMLINKS | RESOLVE_NO_XDEV)` 自顶向下打开目录描述符，只统计元数据大小与 SHA-256 变更指纹（`stamp`），不读取文件内容；遇到符号链接、硬链接、跨挂载点、其他用户归属或目录在预览后变更时一律拒绝清理。
- 回收严格遵循 Freedesktop Trash 规范（`$XDG_DATA_HOME/Trash`，要求与家目录同卷），先独占写入 `.trashinfo` 并 `fsync`，再使用 `renameat2` 移入回收站；回收站不可用或跨卷失败时保留原文件，**严禁静默降级为永久删除**。
- 已安装应用仅开放清理 `cache`，并通过 `renameat2(..., RENAME_EXCHANGE)` 原子交换出空 `cache` 目录，维持玲珑容器下次启动时的私有缓存挂载规则。
- 执行清理前必须通过 `ll-cli` 实时复核安装列表（含底层服务 `includeBaseService: true`）、运行中实例与活跃安装队列，绝不信任 UI 乐观缓存；同一 `appId` 存在多个已安装版本时禁止清理共用数据。

### 三个统一入口

1. **卸载确认弹窗（`AppUninstallFlow` / `AppDataDialog`）**：默认保留本地数据，异步扫描不阻塞普通卸载；未发现有效私有数据时隐藏清理区域；勾选配置/使用记录/应用数据时展示个人数据风险提示；卸载失败或用户取消时绝不清理；卸载成功且部分/全部数据未能移入回收站时独立提示结果，不覆盖卸载成功反馈，并明确提示“清空回收站后才会释放空间”。
2. **应用详情「空间与依赖」本地数据卡片（`AppDataEntry`）**：存在非空私有数据时以分组明细卡片展示各目录占用（与安装包估算占用分开统计），点击可打开缓存管理弹窗仅清理私有缓存。
3. **玲珑环境管理「保存位置」历史残留入口（`StorageManagementTab`）**：按需枚举已不在当前安装列表、无运行实例且无活跃任务的遗留私有目录，支持逐项勾选移入回收站。

## 性能与响应

- 权限修复、本地数据修复和保存位置迁移都可能耗时较长，必须异步执行。
- UI 操作期间只显示轻量进度状态，不阻塞主线程。
- 命令输出截断到 4000 字符，避免大量 corrupted object 输出导致 UI 卡顿。
- 仓库列表只在打开对话框、刷新或写操作成功后重新加载。

## 测试覆盖

已覆盖：

- 仓库 JSON 解析、ANSI 文本兜底解析、仓库命令参数。
- 环境分析中的数据目录权限异常、本地应用数据不可读、空间不足和运行中应用阻断。
- 数据目录权限修复脚本、修复命令和日志参数。
- 本地数据修复命令和日志参数。
- 保存位置迁移脚本内容、危险目标路径拒绝、目标空间不足拒绝。
- Provider 状态加载、修复后刷新、仓库写操作刷新、安装队列活跃时阻断迁移。
- 设置页入口和三 Tab 对话框基础展示。

最终变更必须至少运行：

```bash
/home/hao/Flutter/flutter-stable/bin/flutter analyze
/home/hao/Flutter/flutter-stable/bin/flutter test test/unit/data/repositories/linglong_cli_repository_impl_command_test.dart
/home/hao/Flutter/flutter-stable/bin/flutter test test/unit/application/services/linglong_environment_management_service_test.dart
/home/hao/Flutter/flutter-stable/bin/flutter test test/unit/application/providers/linglong_environment_management_provider_test.dart
/home/hao/Flutter/flutter-stable/bin/flutter test test/widget/presentation/widgets/linglong_environment_management_dialog_test.dart
/home/hao/Flutter/flutter-stable/bin/flutter test test/widget/presentation/pages/setting_page_test.dart
./build/scripts/test-app-data.sh
/home/hao/Flutter/flutter-stable/bin/flutter test test/unit/application/services/app_data_service_test.dart test/widget/app_data_dialog_test.dart
```
