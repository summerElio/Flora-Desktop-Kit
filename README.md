# Flora 桌面四件套

Windows 10（2004 及以上）和 Windows 11 的 x64 电脑可用。四款程序可以分别启动，安装后在桌面和开始菜单都能找到。

## 交给 Codex 安装

把下面这句话连同链接一起发给有本机操作权限的 Codex。

> 请在这台 Windows 电脑安装 https://github.com/summerElio/Flora-Desktop-Kit 的四款工具。按 README 校验并运行 install.ps1，再用 -VerifyOnly 复核。保留原有配置，不开机自启，不替我启动程序或测试麦克风。完成后告诉我四个入口和快捷键。

安装器会下载约 400 MB 的程序、浮窗运行环境和中英双语模型。建议预留 2 GB 空间。不需要 GitHub 登录、Python 或 API 密钥。文件未做代码签名。

| 工具 | 使用方法 | 主要功能 |
| --- | --- | --- |
| 窗口一览 | Ctrl + Tab | 窗口缩略图、搜索、分区和隐藏规则 |
| 内存悬浮球 | 单击悬浮球 | 显示占用、查看进程、按需清理 |
| 说吧 · 离线语音 | Ctrl + Q | 本地中英听写、历史浮窗和取消听写 |
| GeekDesk 分级启动 | Alt + 空格 | 分组、四档优先级、置顶和拼音搜索 |

快捷键在各程序启动后生效。窗口一览运行时会接管 Ctrl + Tab，拦截 Win + Tab 和 Win + Shift + Tab。浏览器切换标签的习惯可能受影响，退出窗口一览可恢复。说吧的快捷键也可能和其他软件冲突。

## 安装与验证

安装前检查系统架构和已有版本。已运行同名程序时，不结束它们，避免同时启动两个版本。安装器只在当前用户目录落地，默认不设置开机启动，不主动启动四款应用。没有麦克风试录。

在 64 位 PowerShell 中下载固定版本脚本，先核对摘要，再执行。以下命令使用 Windows 系统自带的 PowerShell 和 curl，无需更改全局执行策略。

```powershell
$ErrorActionPreference = 'Stop'
$file = Join-Path $env:TEMP ("DesktopKit-" + [guid]::NewGuid().ToString('N') + ".ps1")
$url = 'https://raw.githubusercontent.com/summerElio/Flora-Desktop-Kit/v1.0.0/install.ps1'
& "$env:WINDIR\System32\curl.exe" -fLsS --retry 3 --proto '=https' --proto-redir '=https' -o $file $url
if ($LASTEXITCODE -ne 0) { throw '安装脚本下载失败' }
if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne '308FD7C7E16CCDC2D2641C7D4F2BDFEEFDEEC4626E969717F962E5EA54A48CC7') { throw '脚本校验失败，停止安装' }
Get-Content -LiteralPath $file -Encoding UTF8
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $file
if ($LASTEXITCODE -ne 0) { throw '安装未完成' }
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $file -VerifyOnly
if ($LASTEXITCODE -ne 0) { throw '复核未通过' }
```

- 安装脚本在 [install.ps1](install.ps1)，完整摘要见 [SHA256SUMS.txt](SHA256SUMS.txt)。下载断开后重新运行会复用已通过校验的文件。大文件自动合并，不需要手工下载发布页的分段。
- 依赖 Windows 自带的 .NET Framework、[微软 WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) 和 [VC++ x64 运行库](https://aka.ms/vs/17/release/vc_redist.x64.exe)。缺依赖时，仅通过微软官方渠道补齐后重试。遵守设备管理策略。
- 全新安装采用 Paraformer Online INT8 流式模型。这里的 Online 表示边说边识别，模型在本地运行。默认关闭自动回车和麦克风常开，不带听写记录、账号或私人词库。首次使用时 Windows 可能要求麦克风许可。
- 检测到已有 `%LOCALAPPDATA%\com.henjicc.sayit` 目录会保留原有数据，跳过模型和配置写入。此时实际快捷键和离线能力取决于已有设置。GeekDesk 只生成系统程序示例，自定义应用可拖进面板。
- 同版本再次执行只校验已安装文件。`-NoDesktop` 仅创建开始菜单入口。验收包括入口、文件完整性、全新安装的模型摘要、内存球自检与浮窗依赖导入，不代替实际语音输入测试。

## 文件位置与移除

程序目录为 `%LOCALAPPDATA%\Programs\FloraDesktopKit`，开始菜单位于 `Flora 桌面四件套`。缓存位于 `%LOCALAPPDATA%\FloraDesktopKit\cache\1.0.0`，成功后可清理。

卸载前先正常退出四款程序。保留 GeekDesk 子目录内的 Data、Priorities.json、Links 和备份，再移除本套件程序目录和指向该目录的快捷方式。说吧、窗口一览和内存球的用户设置单独保留，避免误删旧版数据。不要清空共享的听写数据目录。

## 来源和源码

- 窗口一览基于 [GroupedTaskView](https://github.com/summerElio/GroupedTaskView)，附 MIT 许可和本版源码。默认不启动独立守护组件。内存球为独立版，移除了对本机管家的启动和资源采样联动。
- [GeekDesk 2.5.15](https://github.com/BookerLiu/GeekDesk) 采用 Apache-2.0。保留上游程序集，另附分级界面、启动逻辑和初始配置生成器源码。
- [说吧 Say It v2.2.12](https://github.com/henjicc/say-it/tree/v2.2.12) 为 GPL-3.0 定制版。修改了听写取消、输入保护、自动回车开关、模型处理和浮窗联动。对应完整源码包含在同一版本的发布文件中，获取源码不需要安装软件。
- 在上方脚本通过校验后，单独运行 `powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $file -SourceOnly` 即可从 [本版发布页](https://github.com/summerElio/Flora-Desktop-Kit/releases/tag/v1.0.0) 下载并校验 `SayIt-Source.zip`。也可按文件名数字升序以二进制拼接该文件的 .part000 至 .part025，核对 SHA256SUMS.txt。构建说明见源码包 DESKTOP-KIT.md。浮窗 Python 源码在 SayIt.zip 的 Orb 下，启动器源码嵌在安装脚本中。
- 浮窗运行时来自 Python.org 和 PyPI，模型由上游在 ModelScope 提供。各组件沿用对应许可。该项目为社区定制套件，与上游官方发行版分开维护。

