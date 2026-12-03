#!/bin/bash
set -euo pipefail
getconf GNU_LIBC_VERSION
/usr/libexec/zedg --zed /usr/bin/zedg --version
/opt/jdk25/bin/java -version
node --version
git --version
svn --version --quiet
test -s /opt/zedg-offline/seed/installed/java/extension.wasm
test -s /opt/zedg-offline/seed/installed/vue/extension.wasm
test -x /opt/zedg-offline/bin/java-lsp-proxy
test -s /opt/zedg-offline/npm/node_modules/@vue/language-server/bin/vue-language-server.js
test -s /opt/zedg-offline/npm/node_modules/@vtsls/language-server/bin/vtsls.js
test -s /usr/share/vulkan/icd.d/lvp_icd.json
printf '%s\n' '离线运行库和语言服务文件检查通过。'
