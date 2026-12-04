#!/bin/bash
set -euo pipefail
getconf GNU_LIBC_VERSION
/usr/libexec/zedg --zed /usr/bin/zedg --version
/opt/jdk25/bin/java -version
node --version
git --version
svn --version --quiet
mvn --version | sed -n '1p'
gradle --offline --version | sed -n '/^Gradle /p'
test -s /opt/zedg-offline/seed/installed/java/extension.wasm
test -s /opt/zedg-offline/seed/installed/vue/extension.wasm
test -x /opt/zedg-offline/bin/java-lsp-proxy
test -s /opt/zedg-offline/npm/node_modules/@vue/language-server/bin/vue-language-server.js
test -s /opt/zedg-offline/npm/node_modules/@vtsls/language-server/bin/vtsls.js
test -s /usr/share/vulkan/icd.d/lvp_icd.json
test -s /opt/zedg-offline/spring-boot.schema.json
test -s /opt/zedg-offline/lemminx-maven/lemminx-uber.jar
test -s /opt/zedg-offline/lib/lombok.jar
mode=${ZEDG_OFFLINE_BUILD_SYSTEM:-auto}
if [ "$#" -gt 0 ]; then
    [ "$#" -eq 1 ] && [ -d "$1" ] || { printf '%s\n' '--check 接受一个可访问的项目目录。' >&2; exit 2; }
    if [ "$mode" = auto ]; then
        if [ -f "$1/pom.xml" ]; then
            mode=maven
        elif [ -f "$1/settings.gradle" ] || [ -f "$1/settings.gradle.kts" ] ||
             [ -f "$1/build.gradle" ] || [ -f "$1/build.gradle.kts" ]; then
            mode=gradle
        fi
    fi
    printf '可访问项目目录：%s\n' "$1"
    for file in pom.xml settings.gradle settings.gradle.kts build.gradle build.gradle.kts .zed/settings.json; do
        if [ -r "$1/$file" ]; then printf '  %s\n' "$file"; fi
    done
fi
printf '项目导入模式：%s\n' "$mode"
printf '%s\n' '离线运行库和语言服务文件检查通过。'
