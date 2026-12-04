# scoop-proxy

<p align="center">
  <img src="./assets/readme/hero.svg" width="100%" alt="scoop-proxy：一个只补官方 bucket 缺口的代理工具 Scoop bucket；右侧终端演示 scoop bucket add proxy 与安装 bowel 的输出">
</p>

<p align="center">
  <a href="https://github.com/gandli/scoop-proxy/actions/workflows/ci.yml"><img src="https://github.com/gandli/scoop-proxy/actions/workflows/ci.yml/badge.svg" alt="CI status"></a>
  <a href="https://github.com/gandli/scoop-proxy/actions/workflows/auto-update.yml"><img src="https://github.com/gandli/scoop-proxy/actions/workflows/auto-update.yml/badge.svg" alt="Auto Update status"></a>
</p>

一个 [Scoop](https://scoop.sh) bucket，只收录官方 bucket（`main` / `extras` / `versions`）尚未打包的代理与终端工具，目前 42 个：各类 GUI 客户端、组网软件，以及 DPI / SNI 绕过工具。官方已有的（mihomo、sing-box、v2rayN、Tailscale 等）不在这里重复一份，安装方式见下方[官方 bucket 已收录](#官方-bucket-已收录)。所有 manifest 由每周一定时工作流自动跟踪上游版本，无需手动维护。

## 快速开始

```powershell
scoop bucket add proxy https://github.com/gandli/scoop-proxy
scoop install proxy/bowel proxy/husi proxy/v2raya
```

- 本 bucket 只补官方 bucket 的缺口；内核与常见客户端请直接 `scoop install main/mihomo`、`scoop install extras/v2rayn` 等，见下方[官方 bucket 已收录](#官方-bucket-已收录)。
- 支持 64bit 与 arm64 Windows（随上游发布而定）。
- `proxy/uu-remote` 需要管理员权限安装。
- 查看当前版本：`scoop search` 或 `scoop status`。
- 如果之前从 `proxy` bucket 装过现已移出的同名 app（如 `mihomo`、`v2rayn`），先 `scoop uninstall <app>` 再从官方 bucket 安装，避免更新时找不到 manifest。

## 软件收录

各表按名称字典序排列，忽略空格与标点。

### 内核

| App | 说明 |
|---|---|
| [clash-rs](https://github.com/ibigbug/clash-rs) | Rust 实现的 Clash 兼容内核 |

### GUI 客户端

| App | 说明 |
|---|---|
| [Angela Mihomo](https://github.com/dukangalex/AngelaMihomo) | Bettbox 二次开发，支持按配置设置链式代理 |
| [AnyPortal](https://github.com/AnyPortal/AnyPortal) | 可配置与管理 Xray / v2ray / sing-box / Clash / Mihomo 多内核 |
| [Bettbox](https://github.com/appshubcc/Bettbox) | 基于 FlClash 早期版本重构的 Mihomo 多平台客户端 |
| [bowel](https://github.com/21stware/bowel) | mihomo 客户端，覆盖 macOS / Windows / Linux / Android |
| [Carton](https://github.com/821869798/carton) | 贴近官方 SFM 工作流的原生 sing-box 客户端 |
| [ClashMi](https://github.com/KaringX/clashmi) | 跨平台 Clash Mihomo 客户端（64bit） |
| [ClashN](https://github.com/2dust/clashN) | Windows Mihomo GUI，可导入 Clash 配置与部分 V2Ray 订阅（需 .NET 8 Desktop Runtime） |
| [Diodos Desktop](https://github.com/Devi766/Diodos) | Mihomo + Tauri 客户端，原名 FlyClash 桌面版 |
| [FlClashX](https://github.com/pluralplay/FlClashX) | FlClash 社区分支，新增 Android 120Hz 与配置清理 |
| [FlowZ](https://github.com/dododook/FlowZ) | sing-box 桌面客户端，支持链式代理与 TUN |
| [Fluxora](https://github.com/Tiam9173/fluxora) | Flutter + Mihomo 多平台客户端，支持链式代理 |
| [Husi](https://github.com/xchacha20-poly1305/husi) | sing-box GUI 客户端，内置 JBR 运行时（64bit） |
| [Keqdroid](https://github.com/Lemonochka/keqdroid) | Flutter 客户端，内置 Xray 与 Mihomo |
| [NextBox](https://github.com/Efah-Dev/NextBox) | Windows 代理客户端，节点测速、实时连接与托盘控制 |
| [OneXray](https://github.com/YuanDevTeam/OneXray) | Xray-core 跨平台客户端，规则路由与配置备份 |
| [Pandora-Box](https://github.com/snakem982/Pandora-Box) | 简洁的 mihomo 桌面客户端 |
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
| [v2rayA](https://github.com/v2rayA/v2rayA) | 浏览器界面的 V2Ray / Xray 管理客户端 |
| [XrayUI](https://github.com/PhoenixNil/XrayUI-dev) | WinUI 3 + .NET 原生 Windows Xray 客户端，含 Mini 悬浮窗 |
| [ZedSecure](https://github.com/CluvexStudio/ZedSecure) | Xray / sing-box 多引擎客户端，链式代理与自动选路 |

### 命令行 / TUI

| App | 说明 |
|---|---|
| [3proxy](https://github.com/3proxy/3proxy) | 轻量代理服务器套件（HTTP / HTTPS / SOCKS / 端口映射），带插件与流量计数 |
| [Aether](https://github.com/CluvexStudio/Aether) | Rust 编写的 WARP 命令行客户端，支持 MASQUE / WireGuard，提供本地 SOCKS5 |
| [brook](https://github.com/txthinking/brook) | 多协议代理 CLI 与服务端（Brook / Shadowsocks / SOCKS5） |
| [gost](https://github.com/go-gost/gost) | Go 编写的隧道与代理服务端 / 客户端（HTTP / SOCKS / 中继 / 端口转发） |

### 组网与远程

| App | 说明 |
|---|---|
| [Kiri](https://runkiri.com) | 跑在 WSL 2 里的现代容器运行时，兼容 docker CLI / Compose / buildx / Engine API |
| [UU Remote 网易UU远程](https://uuyc.163.com/) | 网易远程桌面访问与控制工具（需管理员权限） |

### 终端 / Agent 工作台

| App | 说明 |
|---|---|
| [Lody](https://lody.ai) | 编码 agent 的远程控制与团队工作台：本机跑 CLI agent，手机 / 桌面端审查 diff |
| [Rex](https://www.superlogical.com/rex) | 现代终端（Windows alpha）：面板、会话、远程主机与命令面板 |

### 辅助工具

| App | 说明 |
|---|---|
| [CloudflareSpeedTest](https://github.com/XIU2/CloudflareSpeedTest) | Cloudflare 优选 IP 延迟与测速工具 |
| [mosdns](https://github.com/IrineSistiana/mosdns) | DNS 分流转发引擎，常与 mihomo 搭配 |
| [ProxiFyre](https://github.com/wiresock/proxifyre) | 进程级 SOCKS5 / HTTPS 强转，Topshelf 服务 + 配置 UI |
| [SNIBypassGUI](https://github.com/racpast/SNIBypassGUI) | 本地 Nginx 反向代理 + DNS 代理的 SNI 绕过工具 |

### 官方 bucket 已收录

以下软件由官方 bucket 直接维护，本 bucket 不重复收录，避免同名 app 解析到两个 bucket、以及 shim 与快捷方式冲突。

| App | 安装 | 来源 |
|---|---|---|
| [Clash.Mini](https://github.com/MetaCubeX/Clash.Mini) | `scoop install extras/clash.mini` | `Extras` |
| [Clash Nyanpasu](https://github.com/libnyanpasu/clash-nyanpasu) | `scoop install extras/clash-nyanpasu` | `Extras` |
| [Clash Party](https://clashparty.org/) | `scoop install extras/clash-party` | `Extras` |
| [clashtui](https://github.com/JohanChane/clashtui) | `scoop install extras/clashtui` | `Extras` |
| [Clash Verge Rev](https://github.com/clash-verge-rev/clash-verge-rev) | `scoop install extras/clash-verge-rev` | `Extras` |
| [FlClash](https://github.com/chen08209/FlClash) | `scoop install extras/flclash` | `Extras` |
| [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) | `scoop install main/goodbyedpi` | `Main` |
| [GUI.for.Clash](https://github.com/GUI-for-Cores/GUI.for.Clash) | `scoop install extras/gui-for-clash` | `Extras` |
| [GUI.for.SingBox](https://github.com/GUI-for-Cores/GUI.for.SingBox) | `scoop install extras/gui-for-singbox` | `Extras` |
| [Hiddify](https://github.com/hiddify/hiddify-app) | `scoop install extras/hiddify` | `Extras` |
| [Karing](https://github.com/KaringX/karing) | `scoop install extras/karing` | `Extras` |
| [mihomo](https://github.com/MetaCubeX/mihomo) | `scoop install main/mihomo` | `Main` |
| [NekoBox for PC](https://github.com/qr243vbi/nekobox) | `scoop install extras/nekobox` | `Extras` |
| [NetBird](https://netbird.io/) | `scoop install extras/netbird` | `Extras` |
| [Netch](https://github.com/netchx/netch) | `scoop install extras/netch` | `Extras` |
| [Proxifier](https://www.proxifier.com/) | `scoop install extras/proxifier` | `Extras` |
| [ProxyBridge](https://github.com/InterceptSuite/ProxyBridge) | `scoop install extras/proxybridge` | `Extras` |
| [RustDesk](https://github.com/rustdesk/rustdesk) | `scoop install extras/rustdesk` | `Extras` |
| [sing-box](https://github.com/SagerNet/sing-box) | `scoop install main/sing-box` | `Main` |
| [Tailscale](https://tailscale.com) | `scoop install extras/tailscale` | `Extras` |
| [Throne](https://github.com/throneproj/Throne) | `scoop install extras/throne` | `Extras` |
| [v2ray](https://github.com/v2fly/v2ray-core) | `scoop install main/v2ray` | `Main` |
| [v2rayN](https://github.com/2dust/v2rayN) | `scoop install extras/v2rayn` | `Extras` |
| [xray](https://github.com/XTLS/Xray-core) | `scoop install main/xray` | `Main` |

> 需要更新的两个例子：官方 `extras/netch` 仍停在 1.9.7（上游已 2.1.3），`extras/rustdesk` 尚无 arm64。本 bucket 不再保留这两份副本，想要新版本可以走官方渠道或向上游 bucket 提 PR。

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
