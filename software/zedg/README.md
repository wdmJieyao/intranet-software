# ZedG v1.30.2 · 麒麟 V10 x86_64 离线版

这是 ZedG v1.30.2 的兼容打包。官方 Linux x86_64 主程序需要 glibc 2.43。本包通过静态链接的 PRoot 使用自带的 Linux 用户态、glibc 和 Mesa 软件渲染。普通用户解压即可尝试运行，系统无需安装新版 glibc、Docker 或 GPU 驱动。

## 下载及启动

1. 在 [GitHub Release](https://github.com/wdmJieyao/intranet-software/releases/tag/zedg-v1.30.2-kylin.1) 下载 `zedg-kylin-v10-x86_64-v1.30.2-offline.tar.gz` 和 `SHA256SUMS`，放在同一目录。
2. 在麒麟 V10 桌面终端运行以下命令。安装目录应位于本地磁盘，并允许执行文件。
3. 打开自己的项目目录，确认信任该工作区后，编辑器才会为它运行语言服务器。

```bash
sha256sum -c --ignore-missing SHA256SUMS
tar --no-same-owner -xzf zedg-kylin-v10-x86_64-v1.30.2-offline.tar.gz
cd zedg-kylin-v10-x86_64
./start-zedg.sh --check
./start-zedg.sh
# 也可以直接打开项目
./start-zedg.sh "$HOME/projects/my-project"
```

默认配置存放在 `~/.local/share/zedg-kylin-offline/`。可用 `ZEDG_OFFLINE_PROFILE` 指定另一套绝对路径。已存在的配置会保留。项目可以放在家目录、`/mnt`、`/media` 或 `/data`。其他目录用 `./start-zedg.sh --bind /实际目录 /实际目录/项目` 显式挂入。PRoot 不提供安全沙箱，应用和项目命令仍具有当前账号的访问权限。

## 内置能力

| 范围 | 功能 |
|---|---|
| Java | Java 扩展 6.8.30、Eclipse JDT LS 1.63.0、Temurin JDK 25、Gradle 语言服务组件、Java Debug Adapter、Maven 3.9.16。包内也有 Lombok，项目需要时可把 `lsp.jdtls.settings.lombok_support` 设为 `true`。 |
| Vue 3 | Vue 扩展 0.4.1、Vue Language Server / TypeScript 插件 3.3.14、vtsls 0.3.0、TypeScript 6.0.3、Node 24.23.0、npm、Prettier。 |
| 配置文件 | HTML / CSS / JSON / YAML 语言服务，XML 扩展和 LemMinX，可编辑 `pom.xml`、`package.json` 等。 |
| Git / SVN | 内置 Git 和 SVN CLI。Git 使用 ZedG 的原生面板。SVN 在任务菜单中提供状态、差异、日志和更新。SVN 检出、提交和冲突处理可在终端用 `svn` 完成。 |

JDK 25 用于语言服务。项目的 Java 8、17、21 等编译版本、Gradle 版本、npm 安装版本和私有依赖，继续由项目文件与公司内网仓库控制。比如通过 `./start-zedg.sh --shell` 打开工具终端，然后选择项目自己的 JDK 执行构建。需要用包内 JDK 执行 Maven 时，可运行 `JAVA_HOME=/opt/jdk25 mvn -o test`，前提是本机已有所需依赖和 Maven 插件。

公司 Git、SVN、Maven、npm 服务仍需可访问对应内网地址和凭据。包内不附公司证书、仓库凭据或私有依赖。Git 和 SVN 可继续使用家目录下的用户配置。内网 HTTPS 若使用公司 CA，请按公司要求配置对应工具的 CA 和证书信任路径。

## 兼容范围和排查

- 需要 **x86_64 Linux 和 X11**。麒麟桌面使用 Wayland 时需有 XWayland 和 `DISPLAY`。包内用 Mesa 的 llvmpipe 软件 Vulkan，渲染由 CPU 承担。
- 启动依赖当前用户可以跟踪自己启动的子进程（ptrace）。若 `--check` 就提示 `ptrace: Operation not permitted`，请让公司 IT 检查该限制，或改用公司批准的容器或编辑器。
- 界面能打开但没有补全时，先确认工作区已信任。日志位于配置目录下的 `logs/Zed.log`。Maven、Gradle 或 npm 私有依赖缺失时，语言服务可能只能解析项目内文件。
- 已在 glibc 2.28 的 Debian 10 用户态验证启动，并在隔离网络的 X11 测试中检查 Java 和 Vue 的语言服务。麒麟 V10 实机的内核、安全策略、X11 和输入法行为需要在目标机验证。

构建来源、许可证和版本见 [第三方清单](THIRD_PARTY.md)。[ZedG 上游发布](https://github.com/WenYin-Community/ZedG/releases/tag/v1.30.2)
