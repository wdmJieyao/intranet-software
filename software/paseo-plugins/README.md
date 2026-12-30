# Paseo 插件离线安装包

## 2026 年 12 月 29 日完整包

[下载完整包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.29-full.1/paseo-plugins-2026.12.29-full.1.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.29-full.1/SHA256SUMS) · [发布页与对应源码](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-2026.12.29-full.1)

本包一次收录此前离线发布过的插件和本机已安装的插件，共 12 个。版本以 Paseo 插件市场当前审核结果为准。

已在 Linux x86_64、Node.js 24.23.0 上断网验证：Paseo 0.19.1 和 0.23.2 均通过全量安装、旧离线目录升级和故障回滚。升级保留了原 Bot 配置。Workboard 0.5.0 的看板读取在 Paseo 0.19.1 和 0.22.4 上通过，在 0.23.2 上显示运行但请求报连接断开。使用 Workboard 时可使用已验证的 Paseo 版本。

### 内网安装或升级

使用已安装 Paseo 0.19.1 或更新版本、Node.js 24 的 Linux x86_64 主机，并在 Paseo 的 **Settings → Plugins** 启用插件。用运行守护进程的账户执行。安装脚本需要 Bash、Python 3 和目标主机的 `paseo` CLI。将完整包和本次发布的 `SHA256SUMS` 放入同一长期保留目录。

```bash
sha256sum --ignore-missing -c SHA256SUMS &&
tar -xzf paseo-plugins-2026.12.29-full.1.tar.gz &&
(cd paseo-plugins-full-20261229 && bash install.sh)
```

完整包可在空白插件环境一次安装全部 12 个。按目录安装过旧版离线包时，同一脚本会跳过内容已匹配的插件、更新原目录里的旧版并保留设置。升级后备份位于原目录旁的 `.<插件 ID>-paseo-20261229-full-backup`，加载失败时恢复旧目录。市场、Git 或 npm 托管安装请沿用原更新方式。也可用 `bash install.sh <插件 ID>` 单独处理一个插件。

首次手动导入时，在 **Settings → Plugins → Install from source** 填写守护进程主机上的 `paseo-plugins-full-20261229/plugins/<插件 ID>` 绝对路径。每个目录都直接包含 `paseo-plugin.json`。安装完成后保留已注册的目录。

Better Paseo Antigravity 启动实际会话需要已安装并登录的官方 `agy >= 1.5.15`。邮箱与外部应用连接需要目标网络和账号配置。包内 `plugins.tsv` 和 `licenses/` 提供固定来源与许可。对应源码可在同一发布页下载。

### 插件清单

| 插件 ID | 版本 | 许可证 |
| --- | --- | --- |
| `agent-observatory` | [2.21.0](https://github.com/zhjiang22/paseo-plugins/tree/962ee46035a7cb5a5b9ad85bede28cacdcb925ad) | MIT |
| `better-paseo-antigravity` | [0.18.0](https://github.com/robbin/paseo-antigravity/tree/0ac6271cbbafd6667e7975554fb9a8294be0ddf1) | Apache-2.0 |
| `host-monitor` | [7952b36](https://github.com/a31521424/paseo-kit/tree/7952b362ff93fb2af53bb346529b5ad1d432b724/plugins/host-monitor) | Apache-2.0 |
| `mermaid` | [0.6.0](https://www.npmjs.com/package/paseo-plugin-mermaid/v/0.6.0) | MIT |
| `paseo-cafe` | [1.1.1](https://www.npmjs.com/package/paseo-cafe/v/1.1.1) | Apache-2.0 |
| `paseo-canvas` | [0.3.1](https://www.npmjs.com/package/paseo-canvas/v/0.3.1) | MIT |
| `paseo-doc-viewer` | [0.8.1](https://github.com/nkwib/paseo-doc-viewer/tree/ef535f7ec6d5ec4921eb85706462223cf5ffb36e) | MIT |
| `paseo-workboard` | [0.5.0](https://www.npmjs.com/package/paseo-workboard/v/0.5.0) | MIT |
| `personal-assistants` | [0.11.3](https://github.com/zwmmm/paseo-bots-plugin/tree/12a0e261aa627f320c37e976f744ae398654bde8) | MIT |
| `progress` | [1.24.1](https://www.npmjs.com/package/@stevecastaneda/paseo-progress/v/1.24.1) | MIT |
| `skills` | [0.4.0](https://www.npmjs.com/package/@gpambrozio/paseo-skills/v/0.4.0) | MIT |
| `vivid-activity` | [0.12.0](https://github.com/zhjiang22/paseo-plugins/tree/4360de35df2b5386475859b858d7642e7c4b2f1c) | MIT |

## 2026 年 12 月 29 日增量更新

[下载增量包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.29-offline.1/paseo-plugins-2026.12.29-offline.1.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.29-offline.1/SHA256SUMS) · [发布页](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-2026.12.29-offline.1)

本次增量包收录 Progress 和 Host Monitor 的最新市场版本。已装旧包的主机可以直接运行本次升级脚本。从空白主机装全套时，依次使用完整包、12 月 25 日增量包和本次增量包。[10 插件完整包](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-v0.19.1-offline.2) · [12 月 25 日增量包](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-2026.12.25-offline.1)

| 插件 | 版本变化 | 主要变化 |
| --- | --- | --- |
| Progress | 1.23.0 → **1.24.1** | 预览前需明确选择文件，问答记录会注明由谁填写。进度面板保留完成比例，移除了耗时估算。[上游说明](https://www.npmjs.com/package/@stevecastaneda/paseo-progress/v/1.24.1) |
| Host Monitor | `14e6ac0` → **`7952b36`** | 监控页面支持切换主机，侧栏可选显示插件 RPC 往返延迟，改进 Windows 网速采样。[上游变更](https://github.com/a31521424/paseo-kit/compare/14e6ac03d78c7430c054894557062426acd3f2e9...7952b362ff93fb2af53bb346529b5ad1d432b724) |

已在 Linux x86_64、Node.js 24.23.0 的断网环境中测试 Paseo 0.19.1 和 0.23.1。两版均通过新装、从旧目录升级和加载失败回滚。功能抽查通过 Host Monitor 延迟和系统统计请求，并核对了 Progress 预览获取的测试文件。

### 内网安装或升级

适用于已启用插件的 Linux x86_64 Paseo 主机。使用守护进程的运行账户执行，需要 Paseo 0.19.1 或更新版本、Node.js 24、Bash 和 Python 3。把压缩包和 `SHA256SUMS` 放在同一目录。

```bash
sha256sum -c SHA256SUMS &&
tar -xzf paseo-plugins-2026.12.29-offline.1.tar.gz &&
(cd paseo-plugins-delta-20261229 && bash install.sh)
```

可运行 `bash install.sh progress` 或 `bash install.sh host-monitor` 单独处理一个插件。脚本识别 12 月 7 日修订版、12 月 13 日增量版和 12 月 25 日增量版中收录的旧版目录。升级保留原路径、插件 ID 和配置，并在原目录旁保留旧版备份。新版加载失败时恢复旧目录。市场、Git 或 npm 托管安装请使用原来的更新方式。

首次手动导入可在 **Settings → Plugins → Install from source** 填写守护进程主机上的 `paseo-plugins-delta-20261229/plugins/<插件 ID>` 绝对路径。每个插件目录直接包含 `paseo-plugin.json`。安装后保留所注册的目录。

插件源码和原始许可证随包提供，具体版本和来源见 `plugins.tsv`。Paseo 主程序可从官方发布页获取，当前稳定版为 0.23.1。[官方发布](https://github.com/getpaseo/paseo/releases/tag/v0.23.1)

## 2026 年 12 月 25 日增量更新

[下载增量包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.25-offline.1/paseo-plugins-2026.12.25-offline.1.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.25-offline.1/SHA256SUMS) · [发布页与对应源码](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-2026.12.25-offline.1)

以下是 12 月 13 日之后的 Paseo 插件更新。增量包包括 4 个已发布插件的新版，以及本机已安装的 Better Paseo Antigravity 0.18.0。新主机如需上次完整包里的其他插件，先安装 12 月 7 日完整包，再运行本次增量包。[12 月 7 日完整包](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-v0.19.1-offline.2) · [12 月 13 日增量包](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-2026.12.13-offline.1)

| 插件 | 版本 | 主要变化 |
| --- | --- | --- |
| Paseo Bots | 0.5.0 → **0.11.3** | 支持跨主机导入 `.bot` 文件，在导入时可以用目标主机的设置或选择当地 Profile；导入的 MCP 和事件任务默认禁用。[上游说明](https://github.com/zwmmm/paseo-bots-plugin/releases/tag/v0.11.3) |
| Progress | 1.22.3 → **1.23.0** | 新增繁体中文，减少后台面板的轮询。[上游说明](https://www.npmjs.com/package/@stevecastaneda/paseo-progress/v/1.23.0) |
| 文档查看器 | 0.7.0 → **0.8.1** | 更新 PDF、Word、Parquet、HEIC 和 WebP 组件，修复新工作树首轮把原有文档计为新增的问题。[上游说明](https://github.com/nkwib/paseo-doc-viewer/releases/tag/v0.8.1) |
| Mermaid | 0.5.3 → **0.6.0** | 全屏图表可拖动平移、滚轮缩放，支持复制图表文字或源码。[上游说明](https://www.npmjs.com/package/paseo-plugin-mermaid/v/0.6.0) |
| Better Paseo Antigravity | **0.18.0** | 修复会话并发开关和退出处理；运行需要官方 `agy >= 1.5.15` 已安装并登录。[上游说明](https://github.com/robbin/paseo-antigravity/releases/tag/v0.18.0) |

已在 Linux x86_64、Node.js 24.23.0 上完成 Paseo 0.19.1 和 0.22.4 的断网安装和升级验证。五个插件均进入运行状态，升级保留了旧 Bot 设置，故意触发加载错误时能够恢复旧版。Antigravity 验证了插件加载。实际会话依赖已登录的官方 `agy`。

### 在内网安装或升级

在已启用插件的 Linux x86_64 守护进程主机上，用运行 Paseo 的账户执行。需要 Paseo CLI、Node.js 24、Python 3 和 Bash。把增量包和同一次发布的 `SHA256SUMS` 放在同一个长期保留目录。

```bash
sha256sum --ignore-missing -c SHA256SUMS &&
tar -xzf paseo-plugins-2026.12.25-offline.1.tar.gz &&
(cd paseo-plugins-delta-20261225 && bash install.sh)
```

可用 `bash install.sh <插件 ID>` 只处理一个插件。脚本支持 12 月 7 日修订版及 12 月 13 日增量版的目录安装，并在原路径升级、保留现有配置。旧版本备份位于原目录旁的 `.<插件 ID>-paseo-20261225-backup`；加载失败时会恢复旧目录并重载。通过插件市场、Git 或 npm 安装的插件，沿用原来的更新方式。

初次手动导入时，在 **Settings → Plugins → Install from source** 填写 `paseo-plugins-delta-20261225/plugins/<插件 ID>` 在守护进程主机上的绝对路径。每个插件目录直接包含 `paseo-plugin.json`，安装后保留其目录。

包内 `plugins.tsv` 列出版本及固定来源，`licenses/` 列出许可。对应源码作为同一发布页的单独附件。Paseo 主程序的当前稳定版为 0.22.4。[Paseo 官方发布](https://github.com/getpaseo/paseo/releases/tag/v0.22.4)

## 2026 年 12 月 13 日增量更新

上次完整包收录的 10 个插件中有 2 个升级。已装完整包的主机只需下载本次增量包和校验文件；新主机也可以从增量包单独安装这两个插件。如需全部 10 个插件，先装 12 月 7 日完整包，再运行增量包的安装脚本。[下载增量包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.13-offline.1/paseo-plugins-2026.12.13-offline.1.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.13-offline.1/SHA256SUMS) · [发布页与对应源码](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-2026.12.13-offline.1) · [上次 10 插件完整包](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-v0.19.1-offline.2)

| 插件 ID | 从完整包升级到 | 主要变化 |
| --- | --- | --- |
| `personal-assistants`（Paseo Bots） | 0.3.8 → **0.5.0** | 新增邮箱触发任务和 Obsidian、Notion、飞书文档连接。Bot 专属 MCP 支持自定义认证头和环境变量。[更新说明](https://github.com/zwmmm/paseo-bots-plugin/releases/tag/v0.5.0) |
| `progress` | 1.20.3 → **1.22.3** | 可下载远端任务的交付文件，排队中的回答可编辑或取消，修复了手机长问题滚动和 ZCode 会话启动。[更新说明](https://github.com/stevecastaneda/paseo-plugins/blob/5c17a450ece647a3674c3c67cf19e88ed68a23bd/progress/README.md#changelog) |

在仅开放本机回环网络的 Linux x86_64、Node.js 24.23.0 环境，已用 Paseo **0.19.1** 和 **0.21.2** 验证设置页导入、脚本新装、从旧包原路径升级和故意触发的回滚。测试读回了原有 Bot 的 ID 与配置，并逐字节核对了通过 Progress 下载的交付文件。

### 在内网安装或升级

使用已启用插件的 Linux x86_64 Paseo 主机。两个插件一起使用时，最低 Paseo 版本为 **0.19.1**。下列脚本需要 Bash、Python 3 和目标守护进程的 `paseo` CLI。插件运行依赖已打入包内。外部应用连接需要单独配置，并能从内网访问服务地址。升级 Progress 前请先送出旧版队列中的回答，遗留的回答需要重新提交。

将增量包和同一发布的 `SHA256SUMS` 放到新的长期保留目录，用运行守护进程的账户执行以下命令。

```bash
sha256sum --ignore-missing -c SHA256SUMS &&
tar -xzf paseo-plugins-2026.12.13-offline.1.tar.gz &&
(cd paseo-plugins-delta && bash install.sh)
```

只装一个插件时可运行 `bash install.sh personal-assistants` 或 `bash install.sh progress`。对从上次离线包按目录安装的插件，脚本会备份原目录，在原路径替换代码并重新加载，保留原插件 ID 和已有配置。升级成功后，备份位于原目录旁的 `.<插件 ID>-paseo-20261213-backup`。加载失败时脚本恢复旧目录并重新加载。脚本会提示使用市场、Git、npm 安装或本地改动的同名插件保留其原更新方式。请保留已注册的插件目录，Paseo 后续将从该路径加载。

手动导入新插件时，在目标主机的 **Settings → Plugins → Install from source** 输入解压后的 **插件目录绝对路径**，例如 `/opt/paseo-updates/paseo-plugins-delta/plugins/personal-assistants`。两个目录均直接包含 `paseo-plugin.json`。已从旧离线包安装的同名插件请使用上述升级脚本。

## 2026 年 12 月 7 日完整包

此包收录 2026 年 12 月 7 日从 Paseo 插件市场核对过的 10 个版本，包含插件文件和固定版本的运行依赖。已在 Linux x86_64、Paseo 0.19.1 和 Node.js 24 下验证。安装过程可断网完成。

[下载离线包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-v0.19.1-offline.2/paseo-plugins-v0.19.1-offline.2.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-v0.19.1-offline.2/SHA256SUMS) · [发布页和源码](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-v0.19.1-offline.2)

### 从 Paseo 设置手动导入

将新包解压到目标 Paseo daemon 主机上的一个新目录。在该主机的 **Settings → Plugins** 启用插件，然后在 **Plugin source** 填写 `paseo-plugins-offline/plugins/<插件 ID>` 的绝对路径并安装。比如包解压到 `/opt/offline.2`，Mermaid 的导入路径就是 `/opt/offline.2/paseo-plugins-offline/plugins/mermaid`。

10 个插件的目录都直接包含 `paseo-plugin.json`。如果旧包已有部分插件装成功，可以继续使用，并保留它们原来的解压目录。只从新包补装缺的插件即可。

### 用脚本安装

先在 Paseo 的 **Settings → Plugins** 为目标主机启用插件。将安装包和 `SHA256SUMS` 复制到目标 daemon 主机的同一目录。用启动该 daemon 的用户运行以下命令。

```bash
sha256sum --ignore-missing -c SHA256SUMS &&
tar -xzf paseo-plugins-v0.19.1-offline.2.tar.gz &&
(cd paseo-plugins-offline && bash install.sh)
```

安装单个插件时，在命令后附上插件 ID，例如 `bash install.sh paseo-canvas`。完整插件目录见包内 `plugins.tsv`。

安装脚本会跳过已占用的插件 ID。如果要继续使用原安装，直接保留它。Paseo 按解压后的目录加载离线插件，请保留目录位置，安装完成后可删除下载的压缩包。此包随附的插件代码适用于全新的配置，已有插件设置和数据由原 daemon 管理。Paseo 本体需事先安装。插件市场、在线素材、远程模型等上游功能仍需各自的网络和配置。

文档查看器沿用上游锁定的 `libheif-js 1.23.5`。libheif 已发布后续安全修复，建议只用当前包查看可信来源的 HEIC 文件。[libheif 1.23.7 发布说明](https://github.com/strukturag/libheif/releases/tag/v1.23.7)

### 完整包收录的版本

| 插件 ID | 上游版本 | 许可证 |
| --- | --- | --- |
| `agent-observatory` | [2.21.0 · 962ee460](https://github.com/zhjiang22/paseo-plugins/tree/962ee46035a7cb5a5b9ad85bede28cacdcb925ad) | MIT |
| `host-monitor` | [14e6ac03](https://github.com/a31521424/paseo-kit/tree/14e6ac03d78c7430c054894557062426acd3f2e9) | Apache-2.0 |
| `mermaid` | [0.5.3](https://www.npmjs.com/package/paseo-plugin-mermaid/v/0.5.3) | MIT |
| `paseo-cafe` | [1.1.1](https://www.npmjs.com/package/paseo-cafe/v/1.1.1) | Apache-2.0 |
| `paseo-canvas` | [0.3.1](https://www.npmjs.com/package/paseo-canvas/v/0.3.1) | MIT |
| `paseo-doc-viewer` | [0.7.0 · 0f39c818](https://github.com/nkwib/paseo-doc-viewer/tree/0f39c81883aef30711e0c5bce4fb2d41a544de0d) | MIT |
| `personal-assistants` | [0.3.8 · 1a111565](https://github.com/zwmmm/paseo-bots-plugin/tree/1a11156565b93950644ed8441c8955ba74e98001) | MIT |
| `progress` | [1.20.3](https://www.npmjs.com/package/@stevecastaneda/paseo-progress/v/1.20.3) | MIT |
| `skills` | [0.4.0](https://www.npmjs.com/package/@gpambrozio/paseo-skills/v/0.4.0) | MIT |
| `vivid-activity` | [0.12.0 · 4360de35](https://github.com/zhjiang22/paseo-plugins/tree/4360de35df2b5386475859b858d7642e7c4b2f1c) | MIT |

插件与 npm 依赖的许可证随安装包分发。额外的 WebAssembly 许可文本在 `licenses/`，对应源码和构建脚本也随同一 GitHub Release 发布。
