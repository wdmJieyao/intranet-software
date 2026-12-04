# 第三方组件和对应源码

| 组件 | 分发版本和源码 |
|---|---|
| ZedG | [v1.30.2 原始发行及对应中文修改源码](https://github.com/WenYin-Community/ZedG/releases/tag/v1.30.2)。同一 GitHub Release 附上游源码包，保留 Zed 的 GPL-3.0 / Apache-2.0 和 ZedG 的 MIT 声明。 |
| PRoot | 静态二进制 v5.5.0，GPL-2.0-or-later。[发布及源码](https://github.com/proot-me/proot/releases/tag/v5.5.0) |
| Debian 运行时 | 随包的 `runtime/usr/share/doc/` 保留软件包版权文件。`debian-components.tsv` 记录二进制包、源码包和版本。对应源码可按该表在 [Debian Snapshot](https://snapshot.debian.org/) 或 [Debian 源码归档](https://sources.debian.org/) 按版本获取。 |
| Java 扩展及原生桥接程序 | [zed-extensions/java v6.8.30](https://github.com/zed-extensions/java/tree/v6.8.30)，Apache-2.0。离线包使用 [工作区导入补丁](tools/patches/zed-java-offline-import.patch) 重新编译 Java 扩展。 |
| Eclipse JDT LS | 1.63.0，EPL-2.0。[源码](https://github.com/eclipse-jdtls/eclipse.jdt.ls/tree/v1.63.0) |
| Temurin JDK | 25.0.5.1+2，GPL-2.0 with Classpath Exception。[发布](https://github.com/adoptium/temurin25-binaries/releases/tag/jdk-25.0.5.1%2B2) · [OpenJDK 对应源码](https://github.com/adoptium/jdk25u) |
| Java Debug Adapter | 0.53.2，使用 [Zed fork 发布及源码](https://github.com/zed-industries/java-debug/releases/tag/0.53.2)。 |
| Gradle | 9.9.3，Apache-2.0。`runtime/opt/gradle-9.9.3/` 保留发行包的 LICENSE 和 NOTICE。[源码](https://github.com/gradle/gradle/tree/v9.9.3) · [二进制校验值](https://services.gradle.org/distributions/gradle-9.9.3-bin.zip.sha256) |
| Gradle 语言服务器 | 从 vscode-gradle 3.18.0 发行中提取语言服务组件。[源码](https://github.com/microsoft/vscode-gradle/tree/3.18.0) |
| Maven / Lombok | [Maven 3.9.16 源码](https://github.com/apache/maven/tree/maven-3.9.16) · [Lombok 1.18.48 源码](https://github.com/projectlombok/lombok/tree/v1.18.48) |
| Spring Boot 配置元数据 | 从 Spring Boot 4.2.0 的 Maven Central 发行制成 YAML schema，Apache-2.0。生成脚本在 `tools/spring-schema.py`，输入摘要在 `upstream-sha256.txt`。[源码](https://github.com/spring-projects/spring-boot/tree/v4.2.0) |
| Vue / HTML / XML 扩展 | [Vue v0.4.1](https://github.com/zed-extensions/vue/tree/v0.4.1) · [Zed HTML 扩展](https://github.com/zed-industries/zed/tree/v1.30.2/extensions/html) · [XML 扩展](https://github.com/sweetppro/zed-xml) |
| LemMinX 与 Maven 扩展 | 默认使用 LemMinX 0.31.2 和 lemminx-maven 0.12.1-SNAPSHOT，EPL-2.0，保留 JAR 的许可及归属信息。[分发和构建来源](https://github.com/weirdo-adam/zed-maven/releases/tag/server-0.31.2-20260920071245) · [LemMinX 源码](https://github.com/eclipse-lemminx/lemminx) · [Maven 扩展源码](https://github.com/eclipse-lemminx/lemminx-maven) |
| LemMinX 原生版 | Red Hat vscode-xml 0.29.3 附带的 Linux x86_64 版本。[发行](https://github.com/redhat-developer/vscode-xml/releases/tag/0.29.3) |
| Node.js / npm 语言服务 | [Node 24.23.0 源码](https://github.com/nodejs/node/tree/v24.23.0)。`npm-package-lock.json` 锁定语言服务的 npm 包及其依赖，包内保留各 npm 组件原有的许可证。 |

该仓库新增的启动和打包脚本使用 MIT 许可证。第三方文件适用各自的许可证。

在 Java 扩展源码根目录应用补丁，再使用 Rust 1.100.1 和 `wasm32-wasip2` 目标构建。用生成的 `target/wasm32-wasip2/release/zed_java.wasm` 替换离线包内 Java 扩展的 `extension.wasm`。

```bash
git apply /path/to/zed-java-offline-import.patch
cargo build --release --locked --target wasm32-wasip2 --package zed_java
```
