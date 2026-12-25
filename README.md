# 内网软件适配与离线发布

这里集中维护为内网环境适配的开源软件、离线安装包和使用说明。下载时请进入对应软件的发布页，在同一目录保存安装包和 SHA-256 校验文件。使用说明里记录了启动方式与已验证的环境。

| 软件 | 当前版本 | 适用场景 | 下载与文档 |
| --- | --- | --- | --- |
| ZedG | v1.30.2-kylin.3 | 麒麟 V10 x86_64，Java、Spring Boot、Vue 3、Git 和 SVN。可从编辑器打开项目并自动识别 Maven 或 Gradle。 | [离线包（975 MiB）](https://github.com/wdmJieyao/intranet-software/releases/download/zedg-v1.30.2-kylin.3/zedg-kylin-v10-x86_64-v1.30.2-kylin.3-offline.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/zedg-v1.30.2-kylin.3/SHA256SUMS) · [发布页](https://github.com/wdmJieyao/intranet-software/releases/tag/zedg-v1.30.2-kylin.3) · [使用说明](software/zedg/) |
| OpenIDEA | v0.1.50-kylin.1 | 麒麟 V10 x86_64，Java 开发。已验证 Linux 5.4 和 glibc 2.31。 | [离线包（609 MiB）](https://github.com/wdmJieyao/intranet-software/releases/download/openidea-v0.1.50-kylin.1/OpenIDEA-0.1.50-KylinV10-x86_64.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/openidea-v0.1.50-kylin.1/OpenIDEA-0.1.50-KylinV10-x86_64.tar.gz.sha256) · [发布页](https://github.com/wdmJieyao/intranet-software/releases/tag/openidea-v0.1.50-kylin.1) · [使用说明](software/openidea/使用说明.md) |
| Paseo 插件 | 2026-12-25 · 5 个插件 | 在 Linux x86_64 上断网安装或升级 Bots、Progress、文档查看器、Mermaid 和 Antigravity。 | [增量包](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.25-offline.1/paseo-plugins-2026.12.25-offline.1.tar.gz) · [SHA-256](https://github.com/wdmJieyao/intranet-software/releases/download/paseo-plugins-2026.12.25-offline.1/SHA256SUMS) · [10 插件完整包](https://github.com/wdmJieyao/intranet-software/releases/tag/paseo-plugins-v0.19.1-offline.2) · [使用说明](software/paseo-plugins/) |

ZedG 和 OpenIDEA 均在断网的 Linux 环境中验证过，目标麒麟实机仍需按各自说明检查。项目所需的内网依赖、证书和仓库访问使用公司的现有配置。

## 发布方式

每个软件独立放在 `software/<软件名>/`。目录内维护启动说明、适配文件、上游源码和许可证信息。每个版本使用独立的 GitHub Release，标签采用 `<软件名>-v<版本>-<适配版本>`，如 `zedg-v1.30.2-kylin.1`。Release 附上离线包、SHA-256 校验文件和需要随包分发的对应源码，发布后更新上面的下载入口。

## 上游与许可

仓库新增的公共目录和发布文档采用 [MIT 许可证](LICENSE)。各软件目录及离线包中的组件适用各自的许可证。各软件的源码与许可清单见 [ZedG](software/zedg/THIRD_PARTY.md) 和 [OpenIDEA](software/openidea/SOURCES.md)。
