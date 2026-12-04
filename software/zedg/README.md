# ZedG v1.30.2 · 麒麟 V10 x86_64 离线版

这是 ZedG v1.30.2 的兼容打包。官方 Linux x86_64 主程序需要 glibc 2.43。本包通过静态链接的 PRoot 使用自带的 Linux 用户态、glibc 和 Mesa 软件渲染。普通用户解压即可尝试运行，系统无需安装新版 glibc、Docker 或 GPU 驱动。

## 下载及启动

1. 在 [GitHub Release](https://github.com/wdmJieyao/intranet-software/releases/tag/zedg-v1.30.2-kylin.2) 下载 `zedg-kylin-v10-x86_64-v1.30.2-kylin.2-offline.tar.gz` 和 `SHA256SUMS`，放在同一目录。
2. 在麒麟 V10 桌面终端运行以下命令。安装目录应位于本地磁盘，并允许执行文件。
3. 打开自己的项目目录，确认信任该工作区后，编辑器才会为它运行语言服务器。

```bash
sha256sum -c --ignore-missing SHA256SUMS
tar --no-same-owner -xzf zedg-kylin-v10-x86_64-v1.30.2-kylin.2-offline.tar.gz
cd zedg-kylin-v10-x86_64
./start-zedg.sh --check "$HOME/projects/my-project"
./start-zedg.sh --maven "$HOME/projects/my-project"
# Gradle 项目
# ./start-zedg.sh --gradle "$HOME/projects/my-gradle-project"
```

启动器会解析传入的项目路径并将家目录外的项目挂入运行环境。打开编辑器后还要访问其他外部目录时，可以从终端用 `./start-zedg.sh --bind /实际目录 /实际目录/项目` 启动。默认使用 Maven 模式。项目根目录只有 Gradle 构建文件时自动使用 Gradle，两种文件都有时优先使用 Maven。

新版默认配置在 `~/.local/share/zedg-kylin-offline-v2/`，按导入模式和额外挂载的目录建立配置，首次打开项目时需重新确认信任。需要保留个人键位和主题时，可将旧配置中的相应设置合并到新版配置。可用 `ZEDG_OFFLINE_PROFILE` 指定配置目录的绝对路径。PRoot 内的应用和任务具有当前账号的访问权限。

## 内置能力

| 范围 | 功能 |
|---|---|
| Java | Java 扩展 6.8.30、Eclipse JDT LS 1.63.0、Temurin JDK 25、Java Debug Adapter、Maven 3.9.16、Gradle 9.9.3 和 Gradle 语言服务。Lombok 1.18.48 默认启用。 |
| Spring Boot | Java 片段 `springapp`、`springrest`、`springtest`，基于 Spring Boot 4.2.0 元数据的 `application*.yml` 和 `application*.yaml` 配置补全，以及 Maven 和 Gradle 的启动、测试任务。 |
| Vue 3 | Vue 扩展 0.4.1、Vue Language Server / TypeScript 插件 3.3.14、vtsls 0.3.0、TypeScript 6.0.3、Node 24.23.0、npm、Prettier。 |
| 配置文件 | HTML / CSS / JSON / YAML 语言服务，XML 扩展和带 Maven 扩展的 LemMinX，支持 `pom.xml` 属性悬停和本地 Maven 仓库补全。 |
| Git / SVN | 内置 Git 和 SVN CLI。Git 使用 ZedG 的原生面板。SVN 在任务菜单中提供状态、差异、日志和更新。SVN 检出、提交和冲突处理可在终端用 `svn` 完成。 |

编辑器终端和 `./start-zedg.sh --shell` 都能直接运行 `mvn` 和 `gradle`。命令优先使用可访问的 `JAVA_HOME`，未设置时使用包内 JDK 25。项目要求 Java 8、17、21 等版本时，按项目配置选用对应 JDK 或工具链。依赖及构建插件已经缓存时，可以执行 `mvn -o test` 或 `gradle --offline test`。

Gradle 模式下，JDT LS 使用内置 `/opt/gradle` 导入，默认关闭 Wrapper 下载。项目自己的 `./gradlew` 仍遵循 `gradle-wrapper.properties`。若项目固定了另一版本，先按公司流程准备对应的分发包和兼容 JDK，再在项目的 JDT LS 配置中指定对应的 `java.import.gradle.home` 和 `java.import.gradle.java.home`。下文的两处 `java` 配置都需要填写。Java 依赖、构建插件、Gradle 工具链和 npm 依赖按项目锁定版本从公司镜像或已有缓存解析。

公司 Git、SVN、Maven、npm 服务仍需可访问对应内网地址和凭据。包内不附公司证书、仓库凭据或私有依赖。Git 和 SVN 可继续使用家目录下的用户配置。内网 HTTPS 若使用公司 CA，请按公司要求配置对应工具的 CA 和证书信任路径。

## 兼容范围和排查

- 需要 **x86_64 Linux 和 X11**。麒麟桌面使用 Wayland 时需有 XWayland 和 `DISPLAY`。包内用 Mesa 的 llvmpipe 软件 Vulkan，渲染由 CPU 承担。
- 启动依赖当前用户可以跟踪自己启动的子进程（ptrace）。若 `--check` 就提示 `ptrace: Operation not permitted`，请让公司 IT 检查该限制，或改用公司批准的容器或编辑器。
- 界面能打开但没有补全时，先确认工作区已信任。日志位于配置目录下的 `logs/Zed.log`。Maven、Gradle 或 npm 私有依赖缺失时，语言服务可能只能解析项目内文件。
- 已在 glibc 2.28 的 Debian 10 用户态验证启动。新版在断网 X11 环境用公开 Spring Petclinic 验证 Maven 项目的 F12 定义跳转，用 Gradle 样例验证离线编译和 Shift+F12 实现跳转。麒麟 V10 实机的内核、安全策略、X11 和输入法行为需要在目标机验证。

## Java 跨模块跳转

用 ZedG 打开包含根 `pom.xml` 或 `settings.gradle(.kts)` 的目录，并确认信任这个工作区。Linux 默认用 **F12** 跳转到定义，**Shift+F12** 跳转到实现。切换过键位方案时，也可从命令面板执行相应操作。

配置里的 `/opt/jdk25`、`/opt/jdtls` 和 `/opt/gradle` 是启动器内的路径，分别对应解压目录里的 `runtime/opt/jdk25`、`runtime/opt/jdtls` 和 `runtime/opt/gradle`。用包里的 `start-zedg.sh` 启动即可访问这些路径。

从解压目录执行下面的命令，可检查编辑器和语言服务器实际能看到的项目文件及导入模式。先将示例替换为真实项目路径。

```bash
PROJECT="/实际路径/公司项目"
./start-zedg.sh --check "$PROJECT"
./start-zedg.sh --maven "$PROJECT"
```

JDT LS 就绪后，跨模块导航还依赖 Maven 或 Gradle 成功导入项目。断网测试中，Maven 缓存为空会导致 JDT LS 无法解析 `maven-resources-plugin` 等构建插件。此时语言服务器可以显示就绪，定义、实现和引用仍可能为空。用项目要求的 JDK 和公司现有的构建命令，先在项目根目录验证构建能解析父 POM、插件和依赖。完全断网时可以用 `mvn -o -DskipTests compile` 检查已有缓存。命令报缺包时，需要先从公司允许的内网 Maven 源补齐依赖和插件。

默认情况下，离线包能读取家目录里的 `~/.m2/settings.xml`。若平时使用 `mvn -s /路径/settings.xml`，把同一文件路径告诉 JDT LS。在项目的 `.zed/settings.json` 中合并以下配置。路径必须在 ZedG 可访问的目录内。

```json
{
  "lsp": {
    "jdtls": {
      "settings": {
        "java": {
          "configuration": {
            "maven": { "userSettings": "/home/你的用户名/.m2/公司-settings.xml" }
          }
        }
      },
      "initialization_options": {
        "settings": {
          "java": {
            "configuration": {
              "maven": { "userSettings": "/home/你的用户名/.m2/公司-settings.xml" }
            }
          }
        }
      }
    }
  }
}
```

设置后重启 JDT LS。完全断网且缓存已齐全时，可在上面两处 `java` 对象中加上 `"import": {"maven": {"offline": {"enabled": true}}}`。如果还需要访问内网 Maven 镜像，请保持 Maven 在线模式。

如果根目录同时存在两种构建配置，可用 `--maven` 或 `--gradle` 指定正确的导入模式。Maven 模式中，若日志出现 Gradle 版本查询失败，可查看 JDT LS 工作区日志确认 Maven 导入结果。成功导入后，可以用 F12 验证定义跳转。

如果仍然无法跳转，先看配置目录中 `logs/Zed.log` 的 JDT LS 启动记录，再看 `java-workspaces/` 下对应工作区的 `.metadata/.log`。优先检查 `Non-resolvable parent POM`、`Could not calculate build plan`、`PKIX` 或编译版本报错。

构建来源、许可证和版本见 [第三方清单](THIRD_PARTY.md)。[ZedG 上游发布](https://github.com/WenYin-Community/ZedG/releases/tag/v1.30.2)
