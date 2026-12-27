# CHANGELOG

本文件统一记录项目开发过程中沉淀的**关键业务约定与行为变更**。
> 约定：今后任何新的业务细节、行为约束或历史经验，一律按时间倒序追加到本文件；

## 变更记录

- 2026-12-27：新增应用私有数据预览、卸载可选清理与历史残留管理（#39）。重构卸载确认弹窗为默认保留、异步扫描、可按类别（应用缓存/偏好设置/使用记录/应用数据）勾选移入回收站；在应用详情「空间与依赖」展示私有数据明细并支持已安装应用单独清缓存（原子交换空目录保留容器挂载语义），在「玲珑环境管理」提供已卸载应用历史残留检查。原生 Linux 通道通过 `openat2` 路径防越界、元数据指纹复核、多版本/运行中保护与纯用户态 Freedesktop 回收站保障安全，失败一律保留原文件且不降级永久删除。详见 docs/21。

- 2026-12-27：新增本地「应用收藏」列表功能（#40）。支持在应用详情页头部按钮及应用卡片右键原生菜单一键收藏/取消收藏（不依赖账号系统，基于 SharedPreferences `linglong-store-favorites-v1` 持久化）；在「我的应用」页新增「收藏」Tab 集中浏览、搜索与直接进入详情或执行安装/更新操作，零额外常驻页面开销。

- 2026-12-27：新增玲珑应用「仅更新依赖」能力（`ll-cli upgrade --deps-only`，#43）。能力按 `ll-cli >= 1.11.0` 正式版开放，低版本隐藏入口且禁止回退普通升级；单应用与全部应用入口均收敛到三点更多菜单中，复用现有任务队列、自动清理偏好与特权 helper 协议，本体版本不变按成功处理并保留原有本体更新提示，批量操作保留逐项诊断。

- 2026-12-27：修复 Copr 源码构建 spec 模板在 `%ifarch x86_64` 中声明 `Source1` 导致 SRPM 与 chroot 阶段缺失 Flutter SDK 归档的问题（#33）；改为在 `%prep` 内按架构 `curl` 下载并校验 sha256，保持 SRPM 架构无关。详见 docs/44。

- 2026-12-27：优化应用详情页，将版本、大小、分类、开发者和架构集中到首屏。截图按窗口宽度分列，支持鼠标翻页和键盘预览。详见 docs/03d 第 3 节。

- 2026-12-27：优化「全部」页的分类导航、结果总数和应用目录。收起分类或缩放窗口时保留当前选项，快速切换分类时丢弃迟到的旧结果。详见 docs/03d 第 2 节。
- 2026-12-27：重排应用详情「空间与依赖」入口和弹窗，突出已安装版本与预估磁盘占用。单模块直接展示明细，多模块支持按模块名搜索。运行环境保留上游树结构与完整标识，刷新只读取当前页签。详见 docs/21。

- 2026-11-29：修复 Gitea 镜像的 Debian 10 打包容器看不到已检出源码的问题。
  使用 Runner 提供的 Docker 工作区路径挂载源码和作业内缓存，保持 GitHub
  和本机打包行为不变，详见 docs/12。
- 2026-10-13：缺少玲珑环境或包管理器服务异常时允许进入商店浏览，启动提醒
  可继续浏览；本机应用、进程与更新页显示环境配置入口，安装、更新及其它
  本机动作统一按能力检查。环境检测与弹窗合并并发，缺环境暂停 CLI 索引、
  本机轮询及队列副作用，修复后完成事实核验再恢复任务；继续浏览不等于
  环境已安装。完整行为、性能约束与验证范围见 docs/59。
- 2026-10-11：按 linyaps 1.13.0/1.14.0 正式源码标签确认新能力最低版本为
  ll-cli 1.14.0，低版/未知隐藏新增入口且不发送新增参数。新增依赖自动清理
  偏好，队列入队冻结、人工重试保持，特权 helper 使用可选类型化布尔参数；
  关闭只保留闲置依赖，不保证历史应用版本。空间分析按需读取全局四维占用，
  五分钟缓存、后台解析，不把分摊值或仓库差额误称为卸载可释放空间；依赖
  保持 base→runtime→app 原始方向，以真实本地实例为查询身份。镜像地区
  沿用仓库管理入口，未知状态不推断关闭，停用保留地区、自动选择清空地区，
  写入后严格回读；未确认快照禁止保留式开关，防止旧地区回写，不承诺任何
  地区始终有可用镜像。详细设计及实施计划见 docs/superpowers/，环境管理
  契约同步至 docs/21。全量测试 1316 项通过、11 项跳过，静态分析、RTL 门禁、
  Linux Release 构建及 helper 75 项检查通过；本机 ll-cli 1.14.0 真实只读输出
  验证通过，未执行真实镜像写入、包操作或清理，也不声称已完成下载测速。
- 2026-10-07：实测在本地直接从 GitHub Release 投递 UOS 商店的路径，发布
  3.7.0 的 amd64/arm64 DEB；复用本机 Python、Chrome 与锁定的投递工具，
  凭据保存在被 Git 忽略的 `private.env`（0600）。补充快速操作手册、SHA256
  校验、更新说明和远端回读验收；成功以逐包报告与商店状态为准，不能只看
  工具退出码。发现旧脚本排除 loong64 导致商店龙芯版本仍为 3.5.0；实查商店
  支持该架构，本地完整发布手册改为核对三个架构。审核中补交被拒绝后，
  维护者撤销为草稿，三个架构已一起重新提审，远端版本与更新说明均核验通过。
  既有 Gitee/Actions 流程不变，详见 docs/53 §10。
- 2026-10-03：设置页「关于」区域复用真实应用 Logo，并在应用名下新增灰色小字号
  署名「本应用由 deepin 社区开发者 Linyaps Simple Store SIG 小组开发」。开发者
  信息行同步显示 `Linyaps Simple Store SIG`，共用配置中的正式小组名称；署名句
  接入全部已支持语言，保留团队原名并适配 RTL、明暗主题与字体缩放（docs/03d §9.3）。
- 2026-10-03：修复详情页安装/更新主按钮在默认窗口下提前移到图标下方的问题。
  头部改按图标、间距、可阅读信息区和主按钮的实际空间预算决定换行，移除
  `920px` 门槛与 `420px` 固定操作区；操作区默认紧凑占位，字体缩放参与信息区预算。
  次级图标的展开标签在剩余空间内省略并保留完整提示/语义，同时为相邻图标预留
  热区，避免 RTL 长标签换行导致悬浮抖动；安装、更新与卸载业务回调保持。
  设计约定见 `docs/superpowers/specs/2026-06-07-app-detail-header-actions-ui-design.md` §3
  与 `docs/superpowers/specs/2026-07-04-app-detail-secondary-actions-redesign.md`「响应式」。
  自动化验证：详情页与按钮相关 79 项 Widget 测试通过，`flutter analyze` 零问题，
  方向布局门禁通过。
- 2026-09-30：应用在 `C`/`POSIX`、无系统语言或未支持的语言环境中统一回退英文，
  为 AppImageHub 国际环境验收提供英文兜底（docs/37）。用户保存的选择与受支持系统
  语言仍优先，中文系统保持简体/繁体匹配；原生标题、通知和全局状态共用兜底，
  语言菜单继续中文置顶。
- 2026-09-30：调整 PR CI 的 Linux 依赖安装顺序，使系统强调色单测在
  GLib/GIO 开发头文件就绪后运行，修复干净 GitHub runner 上的编译失败。
- 2026-09-30：正式版与 Nightly 发版说明改用 Pi Agent 的 `deepseek-flash`，
  Nightly 始终从最近正式版累计到当前源码。模型可使用工作区读写与 shell 工具，
  正文自由组织，不再强制 JSON、编号或条目数量；固定下载与哈希信息继续由
  脚本追加。缺少 `DEEPSEEK_API_KEY` 或模型失败时发布任务直接失败（docs/58）。
- 2026-09-29：Nightly 自此按北京时间月份复用 `nightly-YYYYMM` prerelease，
  月内以新资产和累计发版说明覆盖旧构建，跨月保留上月最后一次成功版本；
  既有日版 Release/tag 不迁移、不删除。Loong64 异步补传只自动处理月版并核对
  源码 SHA，AUR 手动补发仍可显式引用历史日版；默认分支 push 不再逐次触发 CI。
- 2026-09-29：修复 Nightly Loong64 的 Impeller 关闭产物校验失败（docs/42）：
  锁定的龙芯 SDK 头文件遗漏接口声明，但引擎已导出关闭接口。CMake 改以引擎
  动态符号判定能力，缺声明时补兼容声明，确保 runner 保留关闭调用；仍由 ELF
  门禁拦截没有生效的发布产物。
- 2026-09-29：修复分类胶囊展开后变厚：收起态受 64px 吸顶栏约束，实际外高
  约 30px，展开态却使用 48px 内容最小高度。现统一两种布局的胶囊外高，
  展开只增加行数，并让文案/数量徽标居中；按用户要求未运行验证。
- 2026-09-29：推荐页 Banner 改为随应用主题切换的「浅色展台 / 深色画廊」
  （docs/56）：开放式文案配合代码绘制的弧形薄片、图标托板与椭圆展台，
  品牌色仅用于局部反光；移除大面积模糊与玻璃信息框。统一适配明暗主题的
  轮播控件、键盘访问、RTL 和大字号/窄窗口，保留既有数据、详情路由及轮播
  生命周期；取色增加过期响应保护，防止主题快速切换后旧结果回写。

- 2026-09-27：下载管理当前任务卡片在应用中文名下显示 ll-cli 最近明确报告的
  处理包 ID（docs/55 §7）。本体阶段可见应用包 ID，切换依赖时同步更新；准备阶段
  不以固定任务 ID 充数，后处理和终态清空。沿用现有 `InstallProgress` 解析事实，
  不增加 CLI 调用、不改变依赖记录和总体进度；旧 Journal 缺省为空。
- 2026-09-27：下载管理器按 issue #25 的建议展示依赖处理记录（docs/55）：
  只从现有 `ll-cli --json` 的完整 `Installing/Updating <ref>/<module>` 消息中识别
  实际处理过的依赖，父任务卡片下区分“正在处理”和“此前处理”；全局百分比、
  队列任务数及取消/重试保持原语义，不虚构依赖总数或逐项百分比。观察事实由
  `InstallTask` 持久化，旧快照默认空列表；未报告依赖时界面不展示该区域。
  自动化验证：`flutter analyze` 0 问题、方向布局门禁和全量 Flutter 测试通过；
  Omarchy 多依赖真机回归待执行。
- 2026-09-27：修复连续安装/更新时第二项偶发“客户端已有活动任务”（docs/54）。
  原因是 `ll-cli` 输出业务成功后，队列在 helper 发出 `exited` 前就释放执行器并
  启动下一项；取消受理后也曾提前出队。现由 Repository 缓存业务终态，待
  helper 子进程退出或直连进程真实退出后才发布 success/failed/cancelled；取消
  受理期间保持当前任务占位，已落地结果优先于临界取消。helper busy 独立归类为
  execution，不再误触发授权门闩。自动化验证：`flutter analyze` 0 问题、
  全量 Flutter 测试 1187 项通过（11 项条件跳过）、C++ helper 67 项检查通过；
  Omarchy 真机连续任务回归待执行。独立的无进度超时路径仍需后续收敛。
- 2026-09-27：修复 Flutter 3.47 Impeller 关闭逻辑在 GitHub Actions 干净构建中
  未进入最终产物的问题（docs/42）：旧 CMake 在配置阶段扫描尚未由
  `flutter_assemble` 生成的 `linux/flutter/ephemeral` 头文件，本地增量构建会被
  残留文件掩盖，`3.6.0-nightly.20260920+23d2597` 的 amd64/arm64 runner 因而
  没有 `fl_dart_project_set_enable_impeller` 动态引用。能力检测改为读取与目标架构、
  构建模式匹配的 Flutter SDK 缓存头文件，缺失时失败关闭；发布源码副本禁止复制
  ephemeral。新增最终 ELF 门禁，同时核对引擎导出与 runner 引用，并接入统一 bundle
  构建和直接 Release CI；Loong64 Flutter 3.46 仅允许引擎确实缺少 API，未来一旦
  提供该 API 仍强制 runner 保留关闭调用。
- 2026-09-18：修复「应用更新完成后仍残留在更新列表，手动刷新或重启客户端后才消失」。
  根因：`ll-cli upgrade` 报告完成后 `ll-cli list`（已安装快照）不保证立即暴露新版本，
  而更新成功后的同步链路仍无条件用这份快照重算更新列表，于是把刚更新到
  `4.1.13.20` 的应用按其旧版本 `4.1.13.9` 与远端最新版本比对，重新判为可更新
  （真机证据：更新卡片显示 `4.1.13.9 → 4.1.13.20`，而操作队列中该更新任务已
  `success`）。修复分三层：① 新增 `AppOperationTargetMatcher` 统一"目标身份 +
  `expectedVersion`"匹配规则，`AppOperationRecoveryService` 改为复用，保证启动恢复
  与运行期收敛判定口径同源；② `InstalledApps.refresh()` 改为返回是否成功落下新
  快照，并增加请求序号守卫（并发刷新时旧响应必须丢弃，不得覆盖新快照）；
  ③ 新增 `UpdateConvergenceService`：更新成功后由协调器汇总成功任务冻结的
  `expectedVersion`（单任务取自身；一键更新批次只汇总"成功且带期望版本"的更新
  任务，整批只重算一次），有界重试（最多 3 次、间隔 1s）刷新已安装快照并确认
  目标版本可见，未确认时**跳过** `updateAppsProvider.checkUpdates()`，保留协调器
  的乐观移除结果，等下一次成功刷新自然收敛；差量统计上报与该重算解耦，跳过重算
  时仍执行 `scheduleImmediateCheck()`。诊断日志关键字 `[更新收敛]`
  （`reason=listStale|refreshFailed`）。本次按方案 A ①②③ 实施，未纳入按
  `expectedVersion` 过滤更新结果的 A④。自动化门禁：`flutter analyze` 0 问题；
  `flutter test` 1195 通过、11 跳过，仅 3 项与本改动无关的环境受限用例失败
  （`privileged_helper_client_test` 需 `dart` 在 PATH、`polkit_rule_gateway_test`
  属组用例需 root 权限），其中 2 项在将 Flutter 工具链加入 PATH 后通过。
  约定详见 `docs/07-runtime-sequence-and-state-diagrams.md` §9.1。

- 2026-09-10：落地特权 helper 信任边界收敛（docs/51）：pkexec 认证期间同 UID
  进程可替换 helper 文件的 TOCTOU 提权窗口不再接受，所有存在该风险的形态
  （AppImage FUSE/extract-and-run、用户解压 bundle、开发构建）的 install/update
  改为普通用户直连 `ll-cli`（每任务一次系统授权、取消只发 SIGTERM、失败复用
  `authorizationDenied` + 队列授权门闩），helper 仅保留给系统包管理器安装形态
  （DEB/RPM/Copr/AUR，`/opt/linglong-store` root 属主）。判定经
  `AppInstallationProbe.isManagedBySystemPackageManager()`（dpkg/rpm/pacman
  归属查询，探测失败按不可信处理，不得失败开放）：探测命令固定绝对路径并显式
  指定包数据库目录、输出固定 `LC_ALL=C`（防 PATH 垫片与 `DPKG_ADMINDIR` 等环境
  重定向欺骗），未注入解析器或解析异常一律按不可信（fail closed），组合根单次
  解析并在会话内缓存；
  FUSE 暂存机制整体删除（它正是篡改窗口来源，且新规则下不可达）。AppImage/
  解压包的真机回归列入发版清单；AUR 探测以单测覆盖。
- 2026-09-09：落地「安装时免密码确认」开关（docs/50）：设置页新增唯一开关，
  开启/关闭都通过一次 pkexec 提权在同一个 root 进程内完成「读取 → 修改 → 回读」，
  规则文件固定为 `/etc/polkit-1/rules.d/60-linglong-store.rules`（root:root 0644、
  同目录 mktemp + `mv -T` 原子发布、目录 fd flock 串行、只豁免三个安装类 action）。
  本地缓存为单键版本化 JSON `setting_password_free_install_state`；开启且无待同步
  时商店安装改由普通用户执行 `ll-cli`，否则沿用 docs/47 helper，取消按任务启动时
  绑定的路径路由（免密任务只发 SIGTERM，不再 pkexec kill）。新增稳定失败类型
  `authorizationDenied` 与 14 个 l10n 键（10 语言）。自动化门禁全过
  （`flutter analyze` 0 问题、1170 项测试通过、生成源码与方向布局校验通过）；
  docs/50 §10.2 的九项真机验收需在允许修改系统策略的环境执行，**尚未执行**。
- 2026-09-09：修复标题栏应用名在英文、西语等长语言下出现省略号：标题从固定
  240px 截断改为按内容固有宽度优先占位，搜索框让位右移收窄（仍遵循 docs/03b
  §1.3「父容器 50%，最大 534px」）。`CustomTitleBar` 用 `LayoutBuilder` 按窗口
  可用宽度计算标题上限 `_titleReservedForSearchWidth = 260`（保证搜索框在极端
  窄窗口下不低于候选浮层最小可渲染宽度约 56px），只有窗口窄到该阈值都保不住时
  才回退省略号，任何宽度下都不会 Row 溢出；窗口最小宽度 1280px 下 10 种语言
  标题均完整显示。回归测试 `test/widget/presentation/widgets/title_bar_title_test.dart`。
- 2026-09-06：修复特权 helper 安装报「helper fatal error (invalidRequest):
  malformed JSON」（issue #25 报告）：客户端曾用 `writeln(encode())` 写协议
  帧，而帧编码（`_terminateFrame`）已自带 `\n`，多出的空行被 helper 的
  `parseRequestLine` 按致命协议错误处理，任务执行中会话被直接终止。契约
  收敛为「帧自带单行终止符，客户端必须 `write` 原样写帧」；C++ 端补空行
  fatal 契约测试，测试桩 fake_helper.dart 对齐真实语义（空行/坏 JSON 即
  fatal + 停止处理）并串行化行处理——**测试桩严禁比真实实现更宽松，否则
  会掩盖跨边界协议缺陷**。单任务会话不受影响、会话复用场景必现，是当时
  真机验证（独立驱动脚本手写帧）与单测（宽松测试桩）双漏检的根因。
- 2026-09-06：侧边栏支持拖拽调宽（issue #27，docs/49）：新增
  `ResizableSidebar`（`lib/presentation/widgets/resizable_sidebar.dart`）
  承载侧边栏 + 拖拽手柄，宽度唯一事实来源为 Application 层
  `sidebarWidthProvider`（`SidebarWidthPolicy`：默认 176 / 下限 120 /
  上限 400 / 键盘步长 16，持久化键 `sidebar_expanded_width`），两阶段
  契约「帧内 previewWidth 零 IO、dragEnd 一次 commitWidth 落盘」。
  拖拽帧仅更新外层 `SizedBox` 紧约束，sidebar/child 实例不变只重排版
  不重建；`ResizableSidebar` 内部含 `Expanded`，在 AppShell 的 Row 中
  必须以 `Expanded` 挂载，否则非 flex 子项无界宽度会触发 RenderFlex
  崩溃。手柄 8px 热区 + `DragStartBehavior.down`（宽度与指针 1:1）、
  双击重置、左右方向键 ±16、`Semantics` increase/decrease（10 语言
  `a11ySidebarResizeHandle/Hint`）；RTL 下拖拽与按键方向取反。
  ≤768px 自动折叠态（断点收敛为 `Sidebar.autoCollapseBreakpoint`）
  固定 56px 且隐藏手柄。
- 2026-09-04：界面强调色跟随 XDG 系统设置（docs/48）：Linux runner 以 GDBus 订阅
  `org.freedesktop.portal.Settings` 的 `org.freedesktop.appearance/accent-color`
  （`linux/runner/system_accent_color_portal.cc/.h` + `system_accent_color_channel.cc`），
  经 EventChannel `<application-id>/system_accent_color` 发布到
  `LinuxSystemAccentColorGateway` 与根级 `systemAccentColorProvider`；
  `LinglongStoreApp` 是唯一长期订阅者，不持久化，事件驱动不轮询、不加动画。
  主题以系统色为种子走 `ColorScheme.fromSeed(DynamicSchemeVariant.fidelity)`
  派生浅/深角色；portal 不可用或值非法时逐位回退品牌蓝 `#016FFD`。
  强调色令牌收敛为 `colorScheme` 唯一来源：组件一律读取
  `Theme.of(context).colorScheme.primary/onPrimary/primaryContainer`；
  `AppColors.brandPrimary/brandPrimaryLight/brandPrimaryContainerDark` 仅供主题
  回退路径使用、禁止组件直接引用；`AppColorPalette` 已移除 primary 系列；
  Logo 蓝、TOP 标签与 error/warning/success/info 功能色不跟随系统强调色。
  Native 解析单测入口 `bash build/scripts/test-system-accent-color.sh`
  （已挂 CI 独立步骤）。设计文档 `docs/48-xdg-system-accent-color-design.md`，
  致谢建议者 EvernightFedora（issue #22）。
- 2026-09-04：落地 pkexec 重复授权修复（docs/47）：安装/更新传输切换到独立最小
  C++ root helper（`linux/privileged_helper/`，随 bundle 分发于 `libexec/`，
  空 RPATH、不链接 Flutter/GTK）；GUI 侧唯一入口为
  `lib/core/platform/privileged_helper/` 的 `PrivilegedHelperClient`（应用级
  单例）与 `PrivilegedHelperBinary`（bundle 定位 + mountinfo FUSE 检测 +
  一次性暂存），禁止出现第二条 pkexec 启动路径或按安装形态分流业务行为。
  协议为父子 stdin/stdout NDJSON，helper 只接受 install/update/cancel/shutdown
  白名单请求，固定执行 `/usr/bin/ll-cli`；取消经 requestId 发 SIGTERM，不再触发
  第二次授权。授权被取消（pkexec 126）或组件不可用时以
  `authorizationCancelled` / `helperUnavailable` 失败事实挂起队列授权门闩，
  用户明确入队后解除；旧 `pkexec kill` 路径保留待 docs/47 §14 条件满足后删除。
  vendored nlohmann/json v3.11.3 位于 `linux/privileged_helper/third_party/`。
- 2026-08-28：应用不内置任何字体文件（体积原因，MiSans 官方全家桶 217MB）；
  Linux 字体回退栈的简体、繁中、日文变体均以 `MiSans` / `MiSans VF`（实测
  name 表家族名）打头，系统装有 MiSans 的用户中/繁/日界面自动生效，未装则
  自然回落 Noto/文泉驿。繁中为 issue #22 讨论后的「方案 A」决定（MiSans
  繁体码位全覆盖不会混排，笔形为中式/简体习惯，敏感用户可卸载字体回落地区
  字库）；日文为同一用户要求（cmap 覆盖假名与 JIS 专属汉字）。韩文栈禁止
  前插 MiSans——实测其 cmap 无任何谚文字符，前插无效果，谚文由 Noto Sans
  CJK KR 兜底。曾有一个「应用内字体偏好设置」实现被评审否决：无人提出该
  需求，禁止在无用户诉求时为字体回退新增设置项/持久化字段/翻译键。设计文档
  与覆盖实测见 `docs/46-misans-font-fallback-design.md`（致谢建议者
  EvernightFedora）。
- 2026-08-27：新增日/韩/德/法/繁中五种发布语言（`app_ja/app_ko/app_de/app_fr/
  app_zh_Hant.arb`，各 678 键完整翻译，AR流程见 `docs/45-multi-language-expansion-design.md`）。
  伴随三处基础设施升级：①`tryResolveSupportedAppLocale` 升级为打分消歧，zh 与
  zh-Hant 并存时按 language+script+region 择优（TW/HK/MO→繁体，CN/SG/裸 zh→简体）；
  ②语言持久化改存完整 BCP 47 标签（`toLanguageTag()`），旧纯语言码值天然兼容；
  ③主题新增 `AppCjkGlyphVariant` locale 感知 CJK 字形变体（繁中 TC/日 JP/韩 KR
  字库打头），语言选择器菜单最大高度按条目数自适应。新增语言仍遵循
  `docs/38` §9 零代码改动流程；繁体后继维护必须走 OpenCC twp + 校订流程，
  禁止直接手写简体字。
- 2026-08-27：新增 Fedora Copr 源码构建支持：RPM 打包拆分为「二进制重打包」与
  「Copr 源码构建」双轨，发版随 release 附件发布 `linglong-store-<version>.copr.spec`
  与自包含源码归档（版本号与 Source0 已渲染好，Copr 维护者直接提交附件 URL 即可）；
  Flutter SDK 按架构双路引导（x86_64 官方 tarball + sha256，aarch64 git clone +
  commit 锚点），版本锚点与发布容器 `FLUTTER_VERSION` 同步维护。设计文档见
  `docs/44-copr-source-build-design.md`。
- 2026-08-01：新增阿拉伯语（ar）支持后，项目强制方向感知布局约定：新代码禁止
  硬编码物理方向（`Alignment.centerLeft` 等、`EdgeInsets.only(left:/right:)`、
  `TextAlign.left/right`、`Positioned(left:/right:)`），统一使用
  `AlignmentDirectional` / `EdgeInsetsDirectional` / `TextAlign.start/end` /
  `PositionedDirectional`；方向性图标按 `Directionality` 镜像。CI 门禁
  `build/scripts/verify_directional_layout.dart`（已挂进
  `verify-generated-sources.sh`）自动拦截违规，合理豁免需用
  `// ignore: hardcoded_direction` 注释说明理由。阿拉伯语复数（CLDR
  zero/one/two/few/many/other）与 RTL 细节见 `docs/41-arabic-localization-design.md`。
- 2026-07-31：紧邻按钮或设置字段展开的轻量菜单统一使用
  `lib/presentation/widgets/app_anchored_menu.dart` 中的 `AppAnchoredMenu<T>`；标准三点
  入口使用 `AppAnchoredMenuButton<T>`，禁止在 Presentation 重新引入上述旧式组件、
  `showMenu` 或页面私有 Overlay。右键上下文菜单继续使用既有原生
  菜单边界。设置页语言选择保持 `AppLanguageSelector` 单一入口，候选语言只允许来自
  `selectableAppLocales`，新增语言按 `docs/38-arb-driven-linux-metadata.md` 的 ARB 流程
  接入，禁止维护第二份语言白名单。菜单不得读取高频 Provider、执行 IO 或增加展开动画；
  动作项统一保持至少 48px 高度，并保留键盘、焦点恢复和本地化无障碍语义。
- 2026-07-31：发布语言集合与 Linux 本地化元数据统一以 `lib/core/i18n/l10n/app_*.arb` 为唯一人工来源，新增语言必须遵循 `docs/38-arb-driven-linux-metadata.md`：补齐全部 ARB 消息和六个 Linux 元数据键，显式配置 Desktop Entry/AppStream locale 映射，运行资源校验、`flutter gen-l10n` 及 Stable/Nightly 通用渲染验证；禁止在 Desktop/AppStream 模板、打包 Shell 或 smoke test 中增加语言专用变量、占位符和分支。同一字段必须覆盖全部正式语言或在全部语言中都不存在，Presentation 必须使用非空 `AppLocalizations`，不得通过 `?.` 或硬编码单一语言兜底掩盖漏译。
- 2026-07-31：客户端受支持语言唯一来源为 `gen-l10n` 的 ARB 集合，Locale 规范化、首选系统语言匹配、设置页语言列表和无 `BuildContext` 资源加载统一使用 `core/i18n/app_locale.dart`，禁止在 Provider、页面或通知策略中维护语言白名单。每个 `app_<locale>.arb` 必须完整覆盖中文模板消息键和占位符并提交生成文件，`build/scripts/verify_localization_resources.dart` 是生成前强制门禁；俄语数量文案必须保留 ICU `one/few/many/other` 规则。Domain/Application 只传播稳定代码、结构化事实和原始诊断，禁止写入用户可见本地化文案；Flutter/原生窗口标题与一键更新系统通知使用当前 Locale。Desktop Entry/AppStream 的俄语 Stable/Nightly 元数据继续由公共打包渲染器生成，后端内容语言能力不在客户端伪造。
- 2026-07-30：`docs/02-flutter-architecture.md` 是当前代码分层、依赖装配、启动流程和核心状态机的总入口，禁止重新写入迁移初期的假想目录、依赖版本副本或虚构 CI。稳定规则是 Domain 不向外依赖、Application 外部 Repository/Gateway 端口由 `application_dependency_providers.dart` 声明、生产实现只在 `bootstrap/production_dependency_overrides.dart` 装配；`core/` 当前属于跨层共享基础设施，列表 Provider 对 DTO、环境管理对 core/platform、少量 Presentation 对平台/DTO 的直接依赖属于文档化迁移例外，不得继续扩散，修改相关区域时应就近收敛。
- 2026-07-30：Flutter/Dart 参与编译的生成源码统一提交到 Git，禁止在 `.gitignore` 中重新忽略 `*.g.dart`、`*.freezed.dart` 或 `*.mocks.dart`，也禁止手工编辑生成物。注解源码、ARB、生成器或 Flutter SDK 变化时，必须同步提交 `build_runner`、Flutter l10n 和应用身份生成结果；PR CI 统一执行 `build/scripts/verify-generated-sources.sh`，重放生成器并对所有已修改、删除或未跟踪的生成源码失败。发行构建可按架构重新生成，也可在受控场景复用已提交生成物，但两条路径必须以同一 Git 基线为准。
- 2026-07-30：`AppDetailPage` 只负责页面生命周期、全局 Provider 聚合、评论版本选择和详情区域组合；无副作用的安装按钮、更新、评论版本、日志、折叠版本、版本任务匹配和多实例评分统一由 `AppDetailPageLogic` 维护，异步安装/更新/取消/重装/降级/卸载/分享/截图/评论/快捷方式统一由不持久保存 `BuildContext` 的 `AppDetailPageActions` 编排。头部、截图/描述/信息、评论和版本区域禁止直接读取 Provider。头部整体卸载必须解析真实已安装实例并保持 `includeVersion: false`，历史版本卸载保持按版本精确解析和默认 `includeVersion: true`；两个入口必须复用 arch/channel/module 为 4/2/1 权重的实例评分规则。详情页只在已安装时订阅更新列表、存在任务时订阅安装文案、安装中且 CLI 未提供速度时订阅系统网速，禁止扩大高频全局状态的重建范围。
- 2026-07-30：下载管理保持 `showDownloadManagerDialog()` 和 `DownloadManagerDialog` 为唯一公共入口；只有弹窗容器允许订阅 `installQueueProvider`、当前 `InstallMessages`、发行版画像和系统网速，并负责把任务转换为轻量 `DownloadTaskViewData`。标题、概览、当前/等待/历史内容和底栏必须保持纯展示且禁止导入 Application Provider；所有队列动作继续由容器按既有 taskId/appId 语义调用。`DownloadTaskCard` 只保留慢安装 ticker 与复制反馈局部状态，禁止自行订阅全局状态；`InstallTask.commandOutput` 和 `diagnosticMessage` 仍分别是复制日志与错误帮助的唯一来源。
- 2026-07-30：玲珑环境管理对话框保持 `showLinglongEnvironmentManagementDialog()` 和 `LinglongEnvironmentManagementDialog` 为唯一公共入口；原文件只负责 `TextEditingController` 生命周期、单次 Provider 订阅和三个 Tab 组合。确认弹窗、仓库表单、Provider 命令、日志目录和反馈统一由 `LinglongEnvironmentManagementActions` 编排，控制器禁止持久保存 `BuildContext`，异步返回后必须检查 `context.mounted`。环境分析、仓库管理和保存位置 Tab 必须保持无状态，只接收状态与回调，禁止各自新增 Riverpod 订阅或系统副作用；跨区域纯展示组件统一位于 `presentation/widgets/linglong_environment_management/`。
- 2026-07-30：玲珑环境管理的唯一上层入口保持为 `LinglongEnvironmentManagementService` 门面；Provider 和 Presentation 禁止直接依赖其内部系统能力。只读命令与输出解析统一由 `LinglongEnvironmentProbe` 负责，健康问题分类由 `LinglongEnvironmentHealthAnalyzer` 负责，本地数据修复、目录权限修复和 systemd bind mount 保存位置迁移分别由对应单职责服务负责，XDG 日志与临时脚本生命周期统一复用 `LinglongManagementCommandWorkspace`。新增能力必须落到匹配的协作者，禁止继续把 Shell 命令、脚本正文、兼容判断或 UI 逻辑堆回门面。
- 2026-07-30：普通 `ll-cli` 查询与命令统一使用 Domain `LinglongCliFailure/LinglongCliException` 传播失败，Data 只保存命令标签、稳定类别、退出码和原始诊断，不得依赖 locale 或返回自然语言成功/失败字符串。`getInstalledApps/getRunningApps/searchVersions` 只有在命令成功且 JSON 合法时才可返回列表，合法 `[]` 与空输出、非 JSON、字段缺失必须严格区分；`uninstallApp/killApp/pruneApps` 成功返回 `void`，快捷方式返回 `DesktopShortcutResult`。Presentation/Application 禁止通过搜索“失败/异常”等文案判断结果。桌面目录解析必须遵循 `XDG_CONFIG_HOME/user-dirs.dirs`，不得固定读取 `~/.config`，已有 desktop 文件不得覆盖。
- 2026-07-30：安装/更新运行态和 XDG Journal 只允许保存 `AppOperationMessageCode`、`AppOperationFailure`、原始诊断与原始命令输出，禁止 Data/Application 把 `InstallMessages` 生成的本地化文案写入新任务；`message/errorMessage/errorDetail` 仅作为旧 Journal 兼容字段。`LinglongCliRepositoryImpl` 解析安装流时只产出结构化事实，Application 只补充超时、流异常、无终态和恢复中断类别，下载管理与详情页统一在构建时使用当前 locale 和发行版画像调用 `InstallMessages.messageForTask/errorMessageForTask`。错误解决方案查询必须优先读取 `failure.diagnostic`，不得 trim 或改写 ll-cli JSON message。
- 2026-07-30：`InstallQueue` 是应用操作的唯一状态所有者和公开用例入口，但不得重新内联单任务 `ll-cli` 执行、XDG Journal/旧 SharedPreferences 迁移、恢复实例核验、批次完成或 Outbox 推导。单任务生命周期统一由 `AppOperationTaskExecutor` 管理；队列和批次变化必须通过 `AppOperationQueueReducer` / `AppOperationBatchReducer` 纯函数归并；恢复规则统一走 `AppOperationRecoveryService`；完整状态恢复和保存统一走 `AppOperationStateStore`。旧偏好读取只允许通过 `LegacyAppOperationStateRepository` 的 Data 适配器，当前状态禁止再写 SharedPreferences。所有执行事件必须携带 taskId，Notifier 提交前必须核对 currentTask，currentTask 落盘前禁止启动 `ll-cli`。
- 2026-07-30：Application 使用的外部依赖端口统一在 `lib/application/providers/application_dependency_providers.dart` 声明；生产环境的 Data/Platform 具体实现只允许在 `lib/bootstrap/production_dependency_overrides.dart` 创建，并由 `main()` 根 `ProviderScope` 一次性注入。禁止恢复 `core/di` 聚合导出，禁止 Application/Presentation 创建 Repository、Journal 或系统通知 Gateway 的具体实现；业务模块必须显式导入自己使用的 Provider，测试按实际触达范围覆盖端口。
- 2026-07-30：应用操作 Journal 的运行期保存必须使用 latest-wins 合并写：任意时刻最多保留一个正在写入和一个等待写入的最新完整快照，被覆盖调用方只能在更新快照成功落盘后完成，失败写入不得阻断后续快照；禁止恢复为每条 `ll-cli` 进度排队一次 JSON 编码和文件写入。`InstallQueue` 可以立即发布内存进度，但待执行任务提升为 currentTask 后必须先越过 `AppOperationPersistenceBarrier` 才能启动 `ll-cli`；`AppOperationLifecycleCoordinator` 必须在读取 Outbox、记录 attempt 和执行系统通知等外部副作用之间等待最新 Journal 落盘并重新读取状态。JSON schema、XDG State 路径和原子 rename 协议保持不变，只有真实最大快照测量仍超过帧预算时才允许考虑常驻 worker isolate。
- 2026-07-30：Linux 当前应用身份的唯一人工配置源固定为 `config/application_identity.conf`；只允许在其中维护 `APPLICATION_ID`、Stable 兼容 desktop ID 列表和 Nightly 兼容 desktop ID 列表。canonical desktop ID、GTK Application ID、XDG 命名空间、WM Class、AppStream launchable 和系统通知 MethodChannel 必须从该配置派生，禁止在 Dart、CMake、C++、打包、AUR、清理或 smoke 脚本中重新声明。Shell 消费者必须使用 `build/scripts/lib/application-identity.sh` 严格读取，禁止 `source`/`eval` 配置；Dart/CMake 生成物只能由 `build/scripts/generate-application-identity.sh` 更新，并在验证流程执行 `--check`。兼容 desktop ID 按列表完整渲染和安装，历史数据目录 ID 仍属于迁移规则，不得并入当前身份。
- 2026-07-29：一键更新必须创建带完整目标快照的持久化 `AppOperationBatch`，批次完成只能由自己的 taskId 全部终态推导，禁止用全局队列为空判断。队列、当前任务、历史、批次和 Outbox 统一原子写入 `$XDG_STATE_HOME/com.dongpl.linglong-store.v2/operations/queue-v2.json`；恢复更新任务必须精确核验实例和 `expectedVersion`，无法证明成功时标记 `interrupted`。任务成功后的列表同步、统计、自动运行和批次通知统一由启动恢复后常驻的 `AppOperationLifecycleCoordinator` 消费 Outbox，Presentation 禁止监听队列执行全局副作用。批次内单项只乐观移除更新记录，整批结束后完整同步一次。系统通知只通过 `SystemNotificationGateway → Linux MethodChannel → GNotification` 投递，不判断发行版或桌面环境，不调用 `notify-send` 等 Shell 回退；canonical desktop ID 固定为 `com.dongpl.linglong-store.v2.desktop`，旧 desktop ID 只作为隐藏 og 协议兼容入口。通知失败或用户关闭通知不得改变任务结果，测试只覆盖恢复、幂等、偏好和平台编译等真实风险边界。
- 2026-07-26：错误解决方案查询只在 Retrofit `findErrorSolution` 方法通过 `X-Visitor-Id` 携带匿名客户端标识，用于统计同类错误影响数量和调整处理优先级；禁止放入请求 Body 或 Dio 全局拦截器。`VisitorIdentityService` 统一复用既有 `analytics_visitor_id`，不得生成第二套身份或读取硬件/账号信息；后端只应保存时间窗口去重后的聚合计数，统计失败不得影响用户查询解决方案。
- 2026-07-26：安装失败帮助统一走后端数据驱动方案：下载管理仅在用户点击失败红字右侧感叹号时，把 `InstallTask.errorDetail` 中未经 trim 的原始 `message` 和当前语言提交 `/app/error-solution/find`；禁止缓存、本地规则、error code 匹配或客户端脚本兜底。零命中使用锚定小浮窗展示“暂无解决方案 + 社区发帖”，请求失败在同一位置提供重试，多次点击的旧异步响应不得覆盖新任务。命中后完整 Markdown 只允许打开 HTTP/HTTPS 链接和图片；特权脚本必须先用客户端内置 Ed25519 公钥验签，再全文审计确认，最终执行前再次验签，通过 `GuidedRepairService` 统一写临时文件并执行 `pkexec timeout ... bash`。执行上限固定 30 分钟，实时区分 stdout/stderr，完整内容写 XDG 日志，UI 最多保留 512 KiB、执行器结果每通道最多保留 64 KiB；退出码 0 只提示用户主动重试安装，不自动重试。
- 2026-07-25：应用更新支持“持续忽略”，唯一身份固定为 `appId`，忽略状态由 `IgnoredUpdatesProvider + IgnoredUpdateStorage + IgnoredUpdateService` 独立管理并持久化；版本、架构、仓库、模块变化以及卸载重装都不得自动解除。`UpdateAppsProvider` 必须在远程请求前过滤一次、响应写入状态前读取最新忽略集合再过滤一次，避免请求期间忽略操作被旧响应覆盖；UI 禁止复制过滤或持久化逻辑。更新页头部常驻低强调度「已忽略（N）」入口并用弹窗逐项恢复；同应用有活跃安装/更新任务时忽略菜单可见但禁用；恢复成功后统一走 `AppCollectionSyncService.syncAfterSuccessfulOperation()` 刷新已安装应用和更新列表，刷新失败不回滚用户的恢复选择。
- 2026-07-04：应用详情页头部“整体卸载”不得再拼接版本号。`detailState.app` 来自 `/app/getAppDetail` 详情接口，反映服务端“当前展示版本”（通常是最新版本），并不代表本机实际已安装的版本；此前头部卸载直接拿它拼 `appId/version` 传给 ll-cli，版本不一致时会卸载失败或行为不符预期。修复后 `LinglongCliRepository.uninstallApp` 的 `version` 参数改为可空，为空时只传 `appId`；`AppUninstallService.executeUninstall()` 与 `AppUninstallFlow.run()` 新增 `includeVersion` 参数控制 ll-cli 命令是否携带版本号（本地已安装列表移除/卸载统计上报仍使用调用方传入的 `app.version`，因此调用方必须先解析出真实已安装实例）。`app_detail_page.dart` 头部卸载改为：先按 `appId` 从 `installedAppsProvider` 解析真实已安装实例（多实例按 arch/channel/module 打分选最优，复用历史版本卸载的既有打分规则），再以 `includeVersion: false` 执行卸载；历史版本列表卸载继续按版本号精确解析、`includeVersion` 保持默认 `true`。
- 2026-06-30：安装/更新取消改为 `pkexec kill -15 <精确PID>` 协作取消，禁止再用 `pkexec killall -15 ll-cli ll-package-manager` 全局杀进程。设计依据见 `docs/23-install-cancel-sigterm-plan.md`：商店 `Process.start('ll-cli')` 启动的进程，ll-cli 内部 `ensureAuthorized()` 失败后 `execvp("pkexec", ["ll-cli",...])` 替换自身（PID 不变、属主变 root），故商店记录的 PID 经 `ll-cli → pkexec → root ll-cli` 全程连续，就是该次安装任务的精确目标。向该 root 进程发 SIGTERM 与命令行 Ctrl+C 走同一个 signal handler（linyaps `initialize.cpp:122` 的 `catchUnixSignals({SIGTERM,SIGQUIT,SIGINT,SIGHUP})`），触发 `aboutToQuit → cancelCurrentTask → D-Bus Cancel`，daemon 协作中断 OSTree 下载（daemon journal 打印 `has been canceled by user`），不再被强杀。PID 必须从 `CliExecutor.getProcessPid(processId)` 静态方法读取，禁止依赖 repository 实例字段——`linglongCliRepositoryProvider` 是 autoDispose，安装期间实例会被销毁重建导致实例字段丢失 PID；`CliExecutor._activeProcesses` 的清理必须绑定在 `process.exitCode` 回调（进程真实退出），禁止放在 stream finally（autoDispose 级联 cancel stream subscription 时会提前清理）。
- 2026-06-29：`CliOutputParser` 只允许解析 `ll-cli --json` 结构化输出，禁止重新添加 `list/search/ps` 文本表格、冒号键值或安装进度纯文本兜底。已安装列表统一走 `ll-cli list --json [--type=all]`；运行中进程统一走 `ll-cli --json ps` 后再用 `list --json --type=all` 补齐详情，`ps` 在 linyaps 1.12.2 中可能返回 `id/package/pid`，其中 `id` 是容器 ID、`package` 形如 `main:appId/version/arch`，必须从 `package` 提取 `appId`；版本搜索统一走 `ll-cli search <appId> --json`，解析按仓库名分组的 JSON 对象并把父级仓库名写入 `repoName`。安装/更新状态机只由 `install/upgrade --json` JSON line 驱动，非 JSON 行只能作为原始日志保留。修改这些契约时必须先补单元测试，并用真实 `ll-cli --json` 命令验证输出形态。
- 2026-06-21：`build/scripts/clear-local-data.sh` 必须同步覆盖当前 `$XDG_DATA_HOME/$XDG_CONFIG_HOME/$XDG_CACHE_HOME/$XDG_RUNTIME_DIR`、`linglong_store` executable-name 回退目录、`org.linglong-store.LinyapsManager` 旧数据目录、历史 Documents Hive 与应用专属临时残留。`--keep-preferences` 只允许保留各候选数据目录顶层的 `shared_preferences.json`；`/tmp/libCachedImageData` 是 Flutter 通用缓存目录，禁止整目录删除，只能根据本应用 `libCachedImageData.json` 中经过文件名白名单校验的 `relativePath` 精确清理。路径规则变更后必须同步更新并运行 `build/scripts/clear-local-data-smoke-test.sh`。
- 2026-06-20：应用详情标签点击统一进入 `/search_list?tag=...&tagLan=...`，标题栏显示不可拆分 Tag 胶囊；标签搜索继续复用 `searchProvider`、分页和 `/visit/getSearchAppList`，不得把标签伪装成普通 `q` 关键词。`AppTag` 必须保留 `name + language`，Tag 删除后回到普通文本搜索模式。`SearchListPage` 入口优先级为 tag 高于 q；`SearchState` 用 `hasCriteria`（query 或 tag）判断是否已搜索，结果标题读取 `tag?.name ?? query`；标题栏标签模式不构建 TextField，删除胶囊（关闭按钮或 Backspace/Delete，经 `Focus.onKeyEvent` 拦截）后导航回空查询搜索页并恢复输入框。
- 2026-06-20：玲珑环境管理默认健康检查必须以 linyaps 运行路径为准：`ll-cli --json repo show`、`ll-cli --json list`、`ll-cli --json ps`、数据目录权限和空间状态。默认分析禁止再执行底层完整性审计，也禁止把底层 checksum/fsck 差异展示成用户侧“环境异常”；顶部指标统一展示“本地数据”，问题标题统一使用“玲珑本地数据不可用/检测失败”。底层修复命令只属于用户显式确认后的“玲珑本地数据修复”和日志细节。
- 2026-06-20：玲珑本地数据修复必须区分 linyaps 正常 partial pull 与完整性审计检测损坏后的 partial。依据 linyaps 1.13.0 源码，`fetchRefMetaData()` 会使用 commit-only 或 `/info.json` subdir pull，因此单独出现 `partial commits not verified` 不能判定为仓库损坏；只有 `partial commits from fsck-detected corruption`、`Marking commit as partial` 后接 `Repository corruption encountered`，或 `.commitpartial` 内容为 `f` 才表示审计截断后的损坏状态。显式修复后若遇到 fsck partial，必须追加受控 `pkexec bash` 脚本扫描受影响 refs、尽量以 `deepin-linglong` 用户重新拉取，并再次复验；复验仍出现 `Corrupted file object` 或 checksum mismatch 时，结果必须是失败并提示可能是上游仓库数据或 linyaps 本地存储模式兼容问题，禁止再显示“已修复成功”。
- 2026-06-19：玲珑环境管理必须单独识别“玲珑数据目录权限异常”：`ll-package-manager` 服务用户为 `deepin-linglong:deepin-linglong`，如果 `/var/lib/linglong/.version`、`config.yaml`、`states.json`、`repo`、`layers`、`entries`、`merged` 被 root 或其他用户接管，会导致 `.version` 打不开、拉取对象 `mkdirat` 权限不足、layer 目录创建失败。该问题不得再笼统展示为本地数据仓库完整性异常；分析统一由 `LinglongEnvironmentManagementService` 执行 `stat -c %U:%G:%a:%n`，修复统一由环境管理对话框二次确认后调用 `repairLinglongDataPermissions()`，通过 `pkexec bash` 恢复属主、重启 `org.deepin.linglong.PackageManager.service` 并执行 `ll-cli --json repo show` 验证。UI 和 Provider 禁止直接拼接权限修复脚本或散写 `chown/systemctl` 命令。
- 2026-06-18：玲珑本地数据修复必须兼容不同版本底层工具行为：优先执行带全量对象和自动清理的受控修复命令；仅当输出明确表示不支持全量参数时，降级重试不带全量参数的自动清理命令，并追加写入同一日志。若自动清理参数不支持，禁止退化成只检查并伪装修复成功，必须提示当前系统组件无法自动清理问题对象。新版工具输出 `partial commits from fsck-detected corruption` 或先输出 `Marking commit as partial` 后以 `Repository corruption encountered` 返回时，应视为自动清理步骤已执行但仍需重新拉取受影响应用/基础环境；单独出现 `partial commits not verified` 不能判定为仓库损坏。UI 要展示具体 partial commit 数量和后续处理建议，不能再显示笼统“修复失败”。
- 2026-06-14：玲珑环境管理统一入口为设置页「玲珑环境管理」对话框；仓库增删改、默认仓库、优先级和镜像开关必须走 `LinglongRepositoryManagementRepository`（当前由 `LinglongCliRepositoryImpl` 实现），页面和 Provider 禁止直接拼 `ll-cli repo` 命令。环境分析、本地数据修复、数据目录权限修复、保存位置迁移脚本统一收敛到 `LinglongEnvironmentManagementService`；UI 只能通过 `linglongEnvironmentManagementProvider` 触发。保存位置迁移必须遵循 OpenAtom-Linyaps/linyaps#1411 的 systemd bind mount 方案，不得创造“自定义安装目录”业务语义；迁移前必须阻断运行中玲珑应用和安装/更新队列活跃任务，拒绝危险目标路径和目标空间不足场景；迁移脚本必须写日志、保留旧目录备份并在挂载后做只读校验。本地数据修复和保存位置迁移都必须显式二次确认，UI 只展示截断输出，完整输出以日志文件为准。
- 2026-06-10：下载管理当前任务主卡片的阶段文案只允许在进度条上方展示；应用名下方标题区只展示应用身份补充信息（如版本），不得重复渲染 `InstallTask.displayMessage`。慢安装提示行需保持黄色提示图标与中文 caption 首行视觉对齐，后续调整下载中心提示文案时必须同步检查图标/文字对齐。
- 2026-06-08：GitHub Release / Nightly release notes 的总结范围必须由 `generate-changelog.sh <version> <start-ref>` 或仓库变量 `LINGLONG_RELEASE_NOTES_START_REF` 显式指定，禁止把“从某个版本开始总结”写进 AI prompt 的临时自然语言要求；Claude Code 只允许输出 `{"items":["用户可读描述"]}` 结构化文案数组，最终 `## Release Notes` 和 `1、2、3` 编号描述列表必须由脚本渲染，禁止 AI 输出编号、分类前缀或 Markdown，避免再次出现 `0、` 起始编号或 commit 标题复述。prompt 中禁止保留让 AI 删除文件、git 提交或修改仓库的指令。
- 2026-06-08：下载中心 UI 统一采用轻工作面板结构，保持 `showDownloadManagerDialog(context)` 单一入口；面板包含固定顶栏、概览条、当前任务主卡、等待/历史紧凑行和底部状态栏。后续优化只允许调整展示层，不得新增 `ll-cli` 调用、绕过 `installQueueProvider`，也不得改变 `InstallTask.commandOutput` 作为“复制日志”唯一来源的约定。
- 2026-06-08：应用详情页头部安装状态条的复制入口必须复用下载管理任务记录的 `InstallTask.commandOutput`，按钮文案统一为“复制日志”；当匹配任务没有 `commandOutput` 时隐藏复制入口，禁止回退复制 `statusMessage`、`rawMessage`、`errorDetail` 或 `errorMessage`，避免详情页与下载管理日志来源漂移。
- 2026-06-08：`InstallButton(size: ButtonSize.hero)` 在详情页安装中状态必须保持 `144~184px` 稳定宽度；百分比和网速文本在有界宽度内使用单行省略，取消图标和点击取消能力必须保留，禁止通过隐藏网速、隐藏取消入口或放大详情页主按钮来规避 `RenderFlex` 溢出。
- 2026-06-06：网页版商店拉起安装只兼容旧协议 `og://appId`，禁止新增替代 scheme 或扩展 query 业务语义；Linux 包通过 `.desktop` 的 `Exec=... %u` 与 `MimeType=x-scheme-handler/og;` 按 XDG 方式声明能力，应用运行时不得调用 `xdg-mime` 强行覆盖用户默认 handler。冷启动 URL 由 `main(List<String> args)` 注入 `initialOgProtocolUrlsProvider`，已运行实例由 `SingleInstance.protocolUrls` 转发，业务必须统一进入 `OgInstallController -> AppRepository.getAppDetail() -> AppOperationQueueController.enqueueAppOperation()`，不得绕过安装队列或直接新增 `ll-cli` 调用。
- 2026-06-05：下载中心 item 操作必须以 `InstallTask.id` 为唯一身份；删除、取消排队项、重试失败项都不得再按 `appId` 批量影响同应用的其他记录。安装/更新任务需要随 item 保存 `commandOutput`，点击 item 复制该任务的 `ll-cli` 命令与输出，item 删除后对应输出自然随任务记录删除。
- 2026-05-31：Tooltip/复制文案完整性约定——Tooltip 是查看完整内容的入口，业务层、状态层和 Provider 层禁止为了 UI 宽度提前 `substring + ...` 截断文案；视觉省略只能在具体 `Text(maxLines, overflow: TextOverflow.ellipsis)` 上处理。传给 `Tooltip.message`/`richMessage`、`Semantics.label` 和复制按钮的必须是完整文本；安装/更新状态如遇历史 `message` 已带 `...`，必须从 `rawMessage/errorDetail` 还原完整内容，复制按钮不得复制省略后的短文案。
- 2026-05-31：安装/更新任务取消必须以系统级 `pkexec killall -15 ll-cli ll-package-manager` 成功为准；用户取消授权或 killall 失败时，`InstallQueue.cancelTask()` 必须返回 `false` 并保持当前任务 `Installing`，不得清空 `currentTask`、写入 `InstallStatus.cancelled` 历史，或仅凭 Dart 侧 `process.kill()` 判定取消成功。
- 2026-05-27：标题栏搜索候选统一复用 `/visit/getSearchAppList`，候选列表仅展示应用名称；点击候选直接进入详情页，按 `Enter` 或点击搜索图标继续进入 `/search_list`。候选与搜索结果进入详情页时，必须一并透传 `appId + arch + repoName + module`，禁止再丢失身份字段后依赖详情接口回退匹配。
- 2026-05-24：Loong64 发布链当前采用“nightly 异步补传 + release 并入主流程”的收敛策略：新增 `nightly-loong64.yml` 在主 `Nightly` 成功后补传 `loong64` 的 `bundle + deb` 并刷新 nightly release notes / `hashes.sha256`；正式 `release.yml` 并入 Loong64 `bundle + deb` 构建，但 `publish-aur` 与 `update-uos-store` 仍只允许消费 `amd64 + arm64`，禁止把 Loong64 资产误接入 AUR/UOS。Loong64 构建统一走 `build/scripts/build-loong64-in-container.sh` + 外部 `Flutter-Dart-loong64/flutter-loong64-releases` SDK，当前不要尝试在未验证上游工具链前扩到 Loong64 `AppImage`。
- 2026-05-10：应用详情契约必须与列表项身份对齐；列表页进入详情页时必须原样透传 `appId + arch + repoName + module`，后端 `/visit/getAppDetails` 与 `/app/getAppDetail` 在这些字段已知时必须精确匹配，仅在字段缺失时才允许回退到 `runtime/binary` 候选；详情接口禁止再额外叠加列表之外的 `app_level` 可见性过滤。
- 2026-04-29：发行版特殊提示/特殊适配统一走 `LinuxDistributionResolver -> LinglongEnvCheckResult.distribution -> InstallMessages guidance scenario` 链路；启动期环境安装提示由 `LinglongEnvDialog` 按发行版场景渲染，安装失败提醒统一在 `InstallQueue.markFailed()` 收口。新增发行版规则时，禁止重新扩散 `isUos` / `isDeepin` 一类布尔判断。
- 2026-04-21：`nightly.yml` 不再只做 `amd64`；必须同时构建 `amd64 + arm64`，其中 `arm64` 优先走 `ubuntu-24.04-arm` 原生 runner，失败/取消时回退到 QEMU；Nightly 的签名、Release notes、GitHub prerelease 与 `linglong-store-nightly-bin` AUR 都必须按双架构资产（`x86_64 + aarch64`）统一处理，禁止继续保留 amd64-only 假设。
- 2026-03-17：应用列表卡片状态统一迁移到页面级索引 `application_card_state_provider.dart`，由公共 `AppCard` 渲染；列表页禁止再各自复制 `_AppCard` 并手写“安装/更新/打开”判断。
- 2026-03-17：卡片主按钮统一采用三态规则：未安装显示“安装”，已安装且可更新显示“更新”，已安装且无更新显示“打开”；安装队列仅作为 loading/progress 来源，不改变三态决策。
- 2026-03-17：`我的应用` 页按 `appId` 合并多版本，仅展示最高版本；卸载乐观更新必须按 `appId + version` 精确移除，不能整包删除同应用的其他已安装版本。
- 2026-03-17：玲珑进程功能统一迁移回 `我的应用 / 玲珑进程` 双 Tab，进程轮询必须由 `running_process_provider.dart` 统一管理；页面只负责传递“Tab 是否激活”和“页面是否可见”，不要在多个 Widget 里各自起 Timer。
- 2026-03-17：桌面端右键菜单统一使用 `flutter_desktop_context_menu`；进程列表右键菜单与“更多”按钮必须复用同一套菜单动作和同一套行级 loading 状态，避免双份逻辑漂移。
- 2026-03-17：Linux 原生右键菜单深色模式通过 Flutter -> runner 的轻量 MethodChannel 同步当前实际亮度；不要修改第三方菜单插件源码，也不要在 Dart 层伪造一套自绘菜单替代原生菜单。
- 2026-03-17：进程列表右键菜单弹出位置固定为鼠标点击点右下方 `4px`，这是当前与桌面视觉校准后的约定，后续不要随意改回零偏移。
- 2026-03-17：应用图标的远端富化结果统一在 `AppRepositoryImpl.enrichInstalledAppsWithDetails()` 做 TTL 缓存，缓存 key 必须包含 `locale + appId + version + arch + channel + module`；不要在 Provider 刷新链路里每次重新打应用详情接口补图标。
- 2026-03-17：分类筛选胶囊按钮的标签文字需要显式使用紧凑行高并居中对齐，避免中文在 `36px` 高按钮内出现视觉偏上；后续不要直接复用正文默认 `height: 1.5`。
- 2026-03-17：应用安装队列显式区分 `InstallTaskKind.install/update`；更新页、卡片按钮和批量更新入口必须统一走 `app_operation_queue_provider.dart`，不要在页面里直接循环 `enqueueInstall()` 或手写“更新即安装”的入队逻辑。
- 2026-03-17：安装/更新成功后的 installed apps 与 updates 刷新统一走 `app_collection_sync_provider.dart`；不要在页面 build 期监听里分散刷新，也不要在按钮点击回调里各自补写 refresh。
- 2026-03-18：`updateAppsProvider` 必须保持 `keepAlive`；启动页的首次 `_checkUpdates()` 结果要直接供侧边栏红点和更新页复用，不能依赖“进入更新页后再查一次”来驱动红点出现。
- 2026-03-18：缓存系统必须由 `CacheService.init()` 统一初始化，并在 `main()` 中于 `runApp()` 前执行；`CacheService.init()` 不仅要 `Hive.initFlutter()`，还要预先打开 `cache` box，避免业务侧同步 `Hive.box('cache')` 读取时崩溃。
- 2026-03-18：启动流程只保留一个正式 `LaunchPage/LaunchSequence`；`MaterialApp` 首帧依赖的语言、主题和基础设置必须在 Provider `build()` 阶段同步从 `SharedPreferences` 恢复，禁止再增加路由外的“正在初始化”占位页。
- 2026-03-18：修改 Riverpod 注解或 Mockito `@GenerateMocks` 后，必须同步重新执行代码生成并核对生成产物已更新；不要出现源码已改、`*.g.dart`/`*.mocks.dart` 仍保留旧生命周期或旧接口的假修复。
- 2026-03-18：应用详情页版本列表必须统一走 `AppRepository.getVersions()`，并显式传递 `appId + repoName + arch`；仓储层负责“同版本优先保留 binary + 语义版本倒序排序”，页面层只消费规范化结果。版本列表失败时只能显示轻量错误态与重试入口，不能伪装成空列表。
- 2026-03-18：自定义标题栏的 `16px` 水平留白只用于左侧 Logo/标题/搜索内容区；右侧窗口控制按钮组必须贴齐窗口右边缘，且不能通过缩小按钮热区来消除留白。
- 2026-03-18：应用详情页的“创建桌面快捷方式”“卸载”必须直接放在头部主按钮右侧，与主按钮同一行展示；只有 `installedAppsProvider` 确认当前 `appId` 存在本地安装实例时才显示，不能继续藏在更多菜单里，也不能在未安装态展示禁用入口。
- 2026-03-18：应用详情页截图列表必须显式随 `/app/getAppDetail` 请求传 `lang`，并在仓储层把前台 locale 归一成后端约定值（`zh* -> zh_CN`、`en* -> en_US`）；截图可见性以后端按语言精确过滤结果为准，Flutter 页面不做本地回退筛选。
- 2026-03-19：侧边栏顶部固定区只保留 `推荐 / 全部 / 排行 / 服务端动态菜单`；`我的应用 / 下载管理 / 设置` 固定在底部，展开态使用横向并排图标按钮，自动折叠态切换为竖向图标按钮，不要再改回底部文字菜单。
- 2026-03-19：推荐页必须严格对齐当前 Rust 首页，只保留轮播区、`玲珑推荐` 标题和推荐应用列表；分页大小固定为 `30`，首屏支持缓存优先展示，但暂不做页面重新可见后的后台刷新缓存页。
- 2026-03-19：推荐页自动补页不能只依赖滚动触底；当首屏或窗口尺寸变化后内容仍不足一屏时，页面必须在可见态下继续 `loadMore()`，直到列表可滚动或 `hasMore=false`，隐藏态继续暂停这类副作用。
- 2026-03-19：全局搜索入口统一收敛到标题栏真实搜索框；用户在 header 输入后按 Enter 或点击搜索图标进入 `/search_list?q=...`。`SearchListPage` 只负责结果展示，不得再内置第二个搜索框。
- 2026-03-20：Flutter 商店不支持“用户可配置仓库源”；设置页、Provider 和本地偏好都不要再保存/恢复 `repo_name`。接口层和埋点若需要 `repoName`，统一使用 `AppConfig.defaultStoreRepoName`，不要把协议字段误删成业务配置。
- 2026-03-20：GitHub Actions 统一拆为 `ci.yml`（仅 `pull_request` 轻量校验）、`nightly.yml`（`UTC+8 03:00` 的 `amd64` nightly 预发布）和 `release.yml`（正式双架构发版）；`package-smoke-test.sh` 只允许留在 nightly，禁止再放回 PR CI。
- 2026-03-20：Gitee 镜像仓库固定为 `hanplus/flutter-linglong-store`；Git refs 先推 `master` 与 tags，再统一通过 `build/scripts/sync-gitee-release.sh` 同步 GitHub Release，禁止手工在 Gitee 页面逐个上传资产。
- 2026-03-20：`GITEE_REPO` 允许写 `owner/repo` 或完整 `https://gitee.com/...(.git)` URL，但同步脚本内部必须先归一成 `owner/repo` 后再调用 Gitee API。
- 2026-03-22：侧边栏动态菜单配置当前以 Flutter 本地目录 `local_sidebar_menu_catalog.dart` 为准；未来若要切回接口配置，只允许从 `sidebarConfigProvider` 这一处切换数据源，侧边栏项标签与自定义分类页标题必须继续复用同一套菜单解析 helper，禁止各自直接读取后端 `menuName`。
- 2026-03-22：自定义分类页状态必须按 `menuCode` 使用 `customCategoryProvider(code)` 分片管理，禁止再用单例 provider 在 `initState/didUpdateWidget` 中手动切换分类；页头应用数量必须使用 `/app/sidebar/apps` 返回的真实 `total`，分页大小固定与 Rust 旧版对齐为 `30`，语言切换时通过失效 `sidebarConfigProvider` 驱动当前分类 family 重新加载，禁止直接 `invalidate(customCategoryProvider)`。
- 2026-03-22：安装/更新进度链路必须先在仓储层把 `ll-cli --json` 输出正规化，再写入队列；`task.message` 只允许承载可直接展示的规范化文案，原始后端 message 只能放在 `rawMessage/errorDetail` 这类诊断字段里，禁止任何页面直接渲染整段 JSON 原文。
- 2026-03-23：应用详情页评论区统一对接 `/app/getAppCommentList` 与 `/app/saveAppComment`；当前只支持匿名文本评论和只读的帮助数展示，不允许前端擅自增加评分、头像、点赞提交等后端不存在的交互。评论提交成功后必须回源刷新最新评论，不能本地伪造一条临时评论。
- 2026-03-23：评论区“关联版本”禁止继续使用承载大量版本的桌面下拉框；统一改为横向胶囊选择，默认只展示前 `8` 个版本，超出部分通过“展开全部 / 收起”切换。提交评论时使用当前胶囊选中的版本值。
- 2026-03-23：全局提示统一迁移为 `AppShell` 内容区右上角通知中心：页面/组件只能通过 `app_notification_helpers.dart` 触发提示，业务服务层不得直接依赖通知 UI；涉及卸载等应用层流程时，服务返回 typed result，由页面决定展示文案，`lib/` 内禁止继续新增 `ScaffoldMessenger/showSnackBar`。
- 2026-03-23：正式 `release.yml` 必须先完成版本文件产物化、双架构构建与签名，再进入独立 `finalize-release-state` job 推送 release commit 和 tag；禁止在 `prepare-release` 阶段提前改远端分支或打 tag。
- 2026-03-23：release 工具链禁止再硬编码 `/home/han/flutter` 一类维护者本机路径；统一优先使用显式环境变量，其次使用 runner `PATH` 或容器标准路径解析 Dart/Flutter。
- 2026-03-24：GitHub Actions 中的 RPM 签名禁止继续使用 `echo "$GPG_PASSPHRASE" | rpmsign --addsign ...`；`nightly.yml` / `release.yml` 必须在 `~/.rpmmacros` 里显式覆盖 `%__gpg_sign_cmd`，统一走 `gpg --batch --pinentry-mode loopback --passphrase-file ...`，并在签名前先校验 `GPG_KEY_ID` 对应 secret key 已导入。
- 2026-03-24：`linglong-store-nightly-bin` 是替换稳定版的 nightly AUR 包，不允许与 `linglong-store-bin` 并装；nightly 的桌面项、AppStream 和其他用户可见元数据必须显式渲染为 `Nightly`。
- 2026-03-25：卸载拦截约定——所有卸载入口必须通过 `AppUninstallService`（`appUninstallServiceProvider`）；当 `installQueueProvider.currentTask` 存在且 `isProcessing=true` 时，卸载操作必须显示 `UninstallBlockedDialog` 拦截弹窗，不得直接进入卸载确认流程；"查看下载管理"必须复用 `showDownloadManagerDialog(context)`，不允许重复实现下载管理界面；仅运行中任务（`isProcessing=true`）触发拦截，排队等待的任务不阻断卸载。
- 2026-03-25：全局字体语义整改约定——字体唯一真相源为 `lib/core/config/theme.dart`；`AppTextStyles.body=16px`（主正文）、`AppTextStyles.bodyMedium=14px`（标准辅助）、`AppTextStyles.caption=13px`（次要元信息）、`AppTextStyles.tiny=12px`（仅标签/徽章）；**12px 严格限定于标签/徽章/极度受限空间**，普通列表项和页面正文禁止缩减到 12px；修改字体大小时必须同步评估容器高度与对齐，禁止只改字号不验布局。以下四处保留硬编码例外，后续不得擅自修改：①`screenshot_preview_lightbox.dart` 遮罩层小字（13/12px）；②`recommend_page.dart` banner 紧凑按钮（12px, height 30）；③`app_card.dart` 28×28 排名徽章（12px）；④`error_state.dart` 等宽错误详情（12px）。
- 2026-03-25：全部应用页分类筛选约定——统一走 `/visit/getSearchAppList`；分类值必须传 `getDisCategoryList` 返回的真实 `categoryId`，不能再把它当成 `menuCode` 传给 `/app/sidebar/apps`；"全部"态传 `categoryId: null`；全部应用页分页大小与 Rust 旧版对齐为 `30`；`SearchAppListRequest.categoryId` 标注 `@JsonKey(includeIfNull: false)`，`null` 时不参与 JSON 序列化，禁止改回 `includeIfNull: true` 或移除该注解。
- 2026-04-09：侧边栏 KeepAlive 页面切换时，隐藏页不能只更新 `isVisible` 做副作用暂停；`KeepAlivePageWrapper` 必须同时把隐藏页移出绘制树、命中测试树、焦点树和 ticker 树（如 `Offstage + IgnorePointer + ExcludeFocus + TickerMode`），否则新页面骨架屏会与旧页面内容重叠透出，且隐藏页仍可能偷走键盘焦点。
- 2026-04-18：所有分页列表的 loading / “没有更多了” footer 必须独立成整行 sliver（统一复用 `PaginationFooterSliver`）；禁止再把 footer 当成 `ResponsiveAppGrid` 或其他 `SliverGrid` 的最后一个 item 塞进网格，否则视觉上会像占用一个 `AppCard` 坑位并导致居中失真。
- 2026-04-18：全局 `Tooltip` 悬停延迟统一由 `AppTheme.tooltipTheme.waitDuration = 800ms` 控制；禁止在业务组件里继续零散手写 `waitDuration: 300/500ms` 之类局部覆盖，除非有明确的特例交互需求并写清原因。
- 2026-04-18：所有 `ll-cli` 命令日志必须统一走 `CliExecutor`；启动时打印完整命令，执行过程中按行分别记录 `stdout/stderr`，退出时记录 `exitCode + 完整命令`，不要再只打“命令完成”或只打印摘要；业务侧读取 CLI 失败文案时必须优先 `stderr`，为空时回退到 `stdout`。
- 2026-04-19：应用详情页历史版本列表的已安装项必须显示“已安装 + 卸载”操作区；版本行卸载必须复用 `AppUninstallFlow/AppUninstallService` 统一卸载链路，并通过 `ll-cli uninstall appId/version` 精确卸载目标版本，不能再只传 `appId`。
- 2026-04-20：Linux 桌面主题必须在 `AppTheme` 统一配置中文 `fontFamilyFallback`，并通过同一 helper 覆盖 `textTheme` 与所有从 `AppTextStyles` 派生的组件主题文本样式；禁止在页面或单个组件里零散维护不同的字体回退列表。
- 2026-04-20：玲珑环境检测与自动安装必须统一走 Flutter 侧服务层：环境检测只允许通过 `LinglongEnvironmentService` 聚合 `ll-cli --help`、`repo show`、版本号和系统诊断信息；`ll-cli < 1.9.0` 只记 warning、不阻断启动；自动安装脚本必须从后端 `/app/findShellString` 获取，并以 `pkexec bash <temp-script>` 执行，禁止再回退到硬编码脚本 URL、`curl/wget` 直链下载，或通过 `CliExecutor/ll-cli` 间接执行安装脚本。
