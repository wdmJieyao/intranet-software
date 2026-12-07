# Paseo 插件离线安装包

此包收录 2026 年 12 月 7 日从 Paseo 插件市场核对过的 10 个版本，包含插件文件和固定版本的运行依赖。已在 Linux x86_64、Paseo 0.19.1 和 Node.js 24 下验证。安装过程可断网完成。

[下载离线包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-v0.19.1-offline.2/paseo-plugins-v0.19.1-offline.2.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-v0.19.1-offline.2/SHA256SUMS) · [发布页和源码](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-v0.19.1-offline.2)

## 从 Paseo 设置手动导入

将新包解压到目标 Paseo daemon 主机上的一个新目录。在该主机的 **Settings → Plugins** 启用插件，然后在 **Plugin source** 填写 `paseo-plugins-offline/plugins/<插件 ID>` 的绝对路径并安装。比如包解压到 `/opt/offline.2`，Mermaid 的导入路径就是 `/opt/offline.2/paseo-plugins-offline/plugins/mermaid`。

10 个插件的目录都直接包含 `paseo-plugin.json`。如果旧包已有部分插件装成功，可以继续使用，并保留它们原来的解压目录。只从新包补装缺的插件即可。

## 用脚本安装

先在 Paseo 的 **Settings → Plugins** 为目标主机启用插件。将安装包和 `SHA256SUMS` 复制到目标 daemon 主机的同一目录。用启动该 daemon 的用户运行以下命令。

```bash
sha256sum --ignore-missing -c SHA256SUMS &&
tar -xzf paseo-plugins-v0.19.1-offline.2.tar.gz &&
(cd paseo-plugins-offline && bash install.sh)
```

安装单个插件时，在命令后附上插件 ID，例如 `bash install.sh paseo-canvas`。完整插件目录见包内 `plugins.tsv`。

安装脚本会跳过已占用的插件 ID。如果要继续使用原安装，直接保留它。Paseo 按解压后的目录加载离线插件，请保留目录位置，安装完成后可删除下载的压缩包。此包随附的插件代码适用于全新的配置，已有插件设置和数据由原 daemon 管理。Paseo 本体需事先安装。插件市场、在线素材、远程模型等上游功能仍需各自的网络和配置。

文档查看器沿用上游锁定的 `libheif-js 1.23.5`。libheif 已发布后续安全修复，建议只用当前包查看可信来源的 HEIC 文件。[libheif 1.23.7 发布说明](https://github.com/strukturag/libheif/releases/tag/v1.23.7)

## 插件与上游版本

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
