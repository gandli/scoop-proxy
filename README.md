# scoop-proxy

<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="scoop-proxy：一个收录代理工具的 Scoop bucket；右侧终端演示 scoop bucket add proxy 与安装 mihomo 的输出">
</p>

<p align="center">
  <a href="https://github.com/gandli/scoop-proxy/actions/workflows/ci.yml"><img src="https://github.com/gandli/scoop-proxy/actions/workflows/ci.yml/badge.svg" alt="CI status"></a>
  <a href="https://github.com/gandli/scoop-proxy/actions/workflows/auto-update.yml"><img src="https://github.com/gandli/scoop-proxy/actions/workflows/auto-update.yml/badge.svg" alt="Auto Update status"></a>
</p>

一个 [Scoop](https://scoop.sh) bucket，收录 56 个代理工具：mihomo / sing-box / Xray / v2ray 内核，各类 GUI 客户端，Tailscale、NetBird 等组网软件，以及 GoodbyeDPI、SNIBypassGUI 这类 DPI / SNI 绕过工具。所有 manifest 由每周一定时工作流自动跟踪上游版本，无需手动维护。

## 快速开始

```powershell
scoop bucket add proxy https://github.com/gandli/scoop-proxy
scoop install proxy/bowel proxy/mihomo proxy/v2rayn
```

- 支持 64bit 与 arm64 Windows（随上游发布而定）。
- `proxy/tailscale` 与 `proxy/uu-remote` 需要管理员权限安装。
- 查看当前版本：`scoop search` 或 `scoop status`。

## 软件收录

各表按名称字典序排列，忽略空格与标点。

### 代理内核

| App | 说明 |
|---|---|
| [mihomo](https://github.com/MetaCubeX/mihomo) | mihomo (Clash Meta) 内核 |
| [sing-box](https://github.com/SagerNet/sing-box) | sing-box 内核 |
| [v2ray](https://github.com/v2fly/v2ray-core) | Project V 的 v2ray 内核 |
| [xray](https://github.com/XTLS/Xray-core) | Xray 内核 |

### GUI 客户端

| App | 说明 |
|---|---|
| [Angela Mihomo](https://github.com/dukangalex/AngelaMihomo) | Bettbox 二次开发，支持按配置设置链式代理 |
| [AnyPortal](https://github.com/AnyPortal/AnyPortal) | 可配置与管理 Xray / v2ray / sing-box / Clash / Mihomo 多内核 |
| [Bettbox](https://github.com/appshubcc/Bettbox) | 基于 FlClash 早期版本重构的 Mihomo 多平台客户端 |
| [bowel](https://github.com/21stware/bowel) | mihomo 客户端，覆盖 macOS / Windows / Linux / Android |
| [Carton](https://github.com/821869798/carton) | 贴近官方 SFM 工作流的原生 sing-box 客户端 |
| [ClashMi](https://github.com/KaringX/clashmi) | 跨平台 Clash Mihomo 客户端（64bit） |
| [Clash.Mini](https://github.com/MetaCubeX/Clash.Mini) | 简洁的 mihomo GUI |
| [ClashN](https://github.com/2dust/clashN) | Windows Mihomo GUI，可导入 Clash 配置与部分 V2Ray 订阅（需 .NET 8 Desktop Runtime） |
| [Clash Nyanpasu](https://github.com/libnyanpasu/clash-nyanpasu) | 基于 Tauri 的 Clash GUI |
| [Clash Party](https://clashparty.org/) | Mihomo GUI |
| [Clash Verge Rev](https://github.com/clash-verge-rev/clash-verge-rev) | 基于 Tauri 的 Clash Meta GUI |
| [Diodos Desktop](https://github.com/Devi766/Diodos) | Mihomo + Tauri 客户端，原名 FlyClash 桌面版 |
| [FlClash](https://github.com/chen08209/FlClash) | Flutter 构建的多平台 mihomo GUI |
| [FlClashX](https://github.com/pluralplay/FlClashX) | FlClash 社区分支，新增 Android 120Hz 与配置清理 |
| [FlowZ](https://github.com/dododook/FlowZ) | sing-box 桌面客户端，支持链式代理与 TUN |
| [Fluxora](https://github.com/Tiam9173/fluxora) | Flutter + Mihomo 多平台客户端，支持链式代理 |
| [GUI.for.Clash](https://github.com/GUI-for-Cores/GUI.for.Clash) | 轻量 Lua 实现的 mihomo GUI |
| [GUI.for.SingBox](https://github.com/GUI-for-Cores/GUI.for.SingBox) | 轻量 Lua 实现的 sing-box GUI |
| [Hiddify](https://github.com/hiddify/hiddify-app) | sing-box 多平台客户端，远程配置、自动选点与 TUN |
| [Husi](https://github.com/xchacha20-poly1305/husi) | sing-box GUI 客户端，内置 JBR 运行时（64bit） |
| [Karing](https://github.com/KaringX/karing) | 兼容 Clash / sing-box / Shadowrocket 订阅的跨平台客户端 |
| [Keqdroid](https://github.com/Lemonochka/keqdroid) | Flutter 客户端，内置 Xray 与 Mihomo |
| [NekoBox for PC](https://github.com/qr243vbi/nekobox) | Qt 桌面代理管理器，sing-box 内核，覆盖 Windows / Linux |
| [Netch](https://github.com/netchx/netch) | Windows 按进程接管 TCP / UDP 的代理工具（TUN/TAP 模式需 Npcap） |
| [NextBox](https://github.com/Efah-Dev/NextBox) | Windows 代理客户端，节点测速、实时连接与托盘控制 |
| [OneXray](https://github.com/YuanDevTeam/OneXray) | Xray-core 跨平台客户端，规则路由与配置备份 |
| [Pandora-Box](https://github.com/snakem982/Pandora-Box) | 简洁的 mihomo 桌面客户端 |
| [Proxifier](https://www.proxifier.com/) | 按进程与规则把任意应用的连接转发到 SOCKS / HTTPS 代理（便携版，31 天试用） |
| [Satelite](https://github.com/zn0wii/satelite-proxy) | Tauri 2 + Rust 客户端，sing-box / Xray / mihomo 多内核切换 |
| [SFW](https://sing-box.sagernet.org/clients/desktop/) | sing-box 官方 Windows GUI 客户端 |
| [Sing-Box Windows](https://github.com/xinggaoya/sing-box-windows) | Tauri 2 打造的 sing-box 客户端，带状态监控与内核管理 |
| [SingCast](https://github.com/mapleafgo/singcast) | 由 Clash for Flutter 演进，统一把多种订阅转换为 sing-box 配置 |
| [Sockrocket](https://github.com/sockrockets/sockrocket) | Sockrocket Rust 内核客户端，支持 SS / VMess / VLESS / Hysteria2 等 |
| [Sparkle](https://github.com/xishang0128/sparkle) | Mihomo Party 的 fork |
| [Stelliberty](https://github.com/Kindness-Kismet/stelliberty) | 导入 Clash / Base64 订阅并启用系统代理的桌面客户端（需 .NET 11 Runtime） |
| [Sudoku Desktop](https://github.com/SUDOKU-ASCII/sudoku-desktop) | Sudoku 协议桌面客户端，sudoku:// 节点配合 TUN |
| [Swell-Box](https://github.com/yaog6700-bit/Swell-Box) | Go + sing-box 轻量托盘客户端，内置官方 Web Dashboard |
| [Swell Proxy](https://github.com/yaog6700-bit/Swell-Proxy) | WinUI 3 + sing-box 原生客户端，规则分流与运行观测 |
| [Throne](https://github.com/throneproj/Throne) | sing-box 驱动的跨平台代理 GUI（Nekoray 后继） |
| [v2rayA](https://github.com/v2rayA/v2rayA) | 浏览器界面的 V2Ray / Xray 管理客户端 |
| [v2rayN](https://github.com/2dust/v2rayN) | Xray / sing-box / mihomo 多内核 GUI |
| [XrayUI](https://github.com/PhoenixNil/XrayUI-dev) | WinUI 3 + .NET 原生 Windows Xray 客户端，含 Mini 悬浮窗 |
| [ZedSecure](https://github.com/CluvexStudio/ZedSecure) | Xray / sing-box 多引擎客户端，链式代理与自动选路 |

### 命令行 / TUI

| App | 说明 |
|---|---|
| [Aether](https://github.com/CluvexStudio/Aether) | Rust 编写的 WARP 命令行客户端，支持 MASQUE / WireGuard，提供本地 SOCKS5 |
| [clashtui](https://github.com/JohanChane/clashtui) | mihomo / sing-box TUI 客户端 |

### 组网与远程

| App | 说明 |
|---|---|
| [Kiri](https://github.com/libracoder/kiri) | 轻量容器运行时，内置本地域名与 Ngrok 替代隧道（需 WSL 2） |
| [NetBird](https://netbird.io/) | 支持 SSO/MFA 的 WireGuard overlay 网络 |
| [RustDesk](https://github.com/rustdesk/rustdesk) | 开源远程桌面软件（Rust 编写），支持自建服务器 |
| [Tailscale](https://tailscale.com) | 基于 WireGuard 的 mesh VPN（需管理员权限） |
| [UU Remote 网易UU远程](https://uuyc.163.com/) | 网易远程桌面访问与控制工具（需管理员权限） |

### 辅助工具

| App | 说明 |
|---|---|
| [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) | 基于 WinDivert 的 DPI 绕过工具，不提供代理、订阅或 VPN 隧道 |
| [SNIBypassGUI](https://github.com/racpast/SNIBypassGUI) | 本地 Nginx 反向代理 + DNS 代理的 SNI 绕过工具 |

### 另见

[ProxyBridge](https://github.com/InterceptSuite/ProxyBridge) 是 MIT 协议的进程级 TCP / UDP 转发工具（Proxifier 的开源替代），已由官方 `extras` bucket 收录并紧跟上游更新，直接 `scoop install extras/proxybridge` 即可。本 bucket 不重复收录，避免两个 bucket 同时使用时出现 shim 与快捷方式冲突。

## 特性

- **每周一自动更新** — 定时 workflow 跟踪上游 release，自动改写版本并回填下载 hash。
- **CI 深度测试** — 每个 commit 跑五层校验：官方 Pester 套件、静态规则（架构覆盖、版本字面量、checkver 正则）、跨 manifest shim 冲突扫描、URL 存活探测、autoupdate 展开验证（版本可解析、URL 无残留占位符、hash 源可用）。本地可用 `pwsh bin/deep-test.ps1 -LintOnly` 只跑前两层离线检查。
- **hash 校验** — 优先使用上游官方校验文件或 GitHub release digest，无官方源时由 CI 下载回填。
- **双架构** — manifest 覆盖 64bit 与 arm64（随上游发布而定）。

## 自动维护

本 bucket 的日常维护完全由 workflow 承担，不需要人工介入：

| 环节 | 触发 | 行为 |
|---|---|---|
| 版本跟踪 | 每周一 06:00 UTC | 运行官方 `checkver -Update`，从上游 release 改写版本与下载地址 |
| hash 回填 | 紧接上一步 | 优先取 GitHub release asset digest，无 digest 时下载文件计算 SHA256 |
| 变更校验 | 每个文件 | JSON 与编码校验、必填字段校验、URL 存活探测、**版本降级拒绝** |
| 失败隔离 | 单文件失败 | 只回滚该文件（`git checkout --`），其余照常更新发布，bucket 始终可安装 |
| 问题上报 | 有失败时 | 自动开（或追加）label 为 `maintenance` 的 issue，写明原因与 run 链接 |
| 自动恢复 | 恢复后的首个成功 run | 自动关闭对应 issue 并留「Recovered」说明 |
| 漂移巡检 | 每周一 04:00 UTC | 全量 CI 深度测试，发现链接失效、hash 源不可用、上游漂移即开 issue |

需要人工介入的只有一种情况：某个上游彻底停了或换了发布方式，issue 里会写明是哪个 manifest——其余情况下一轮自动重试就能自愈。

<p align="center">
  <img src="./assets/readme/how-it-works.svg" width="100%" alt="自动更新流程：上游 GitHub Releases 发布新版，每周一 auto-update workflow 改写 manifest，CI 深度测试校验，用户通过 scoop update 获取更新">
</p>
