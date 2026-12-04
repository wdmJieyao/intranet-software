#!/bin/bash
set -euo pipefail

profile=${ZEDG_OFFLINE_PROFILE:?}
stock=/opt/zedg-offline
install -d "$profile/config" "$profile/extensions/installed" "$profile/extensions/work/java"
if [ ! -e "$profile/config/settings.json" ]; then
    python3 - "$stock/settings.json" "$profile" "${ZEDG_OFFLINE_BUILD_SYSTEM:-auto}" <<'PYTHON'
import json
from pathlib import Path
import sys

template, profile = map(Path, sys.argv[1:3])
mode = sys.argv[3]
settings = json.loads(template.read_text())
jdtls = settings["lsp"]["jdtls"]
jdtls["settings"]["data_directory"] = str(profile / "java-workspaces")
if mode in ("maven", "gradle"):
    imports = {
        "maven": {"enabled": mode == "maven"},
        "gradle": {"enabled": mode == "gradle"},
    }
    if mode == "gradle":
        imports["gradle"].update(
            home="/opt/gradle",
            wrapper={"enabled": False},
            java={"home": "/opt/jdk25"},
        )
    java = {"import": imports}
    jdtls["settings"]["java"] = java
    jdtls["initialization_options"] = {"settings": {"java": java}}
try:
    with (profile / "config/settings.json").open("x") as output:
        json.dump(settings, output, ensure_ascii=False, indent=2)
        output.write("\n")
except FileExistsError:
    pass
PYTHON
fi
if [ ! -e "$profile/config/tasks.json" ]; then
    install -m 0600 "$stock/tasks.json" "$profile/config/tasks.json"
fi
for extension in "$stock"/seed/installed/*; do
    target=$profile/extensions/installed/${extension##*/}
    if [ ! -e "$target" ]; then cp -a -- "$extension" "$target"; fi
done
if [ ! -e "$profile/extensions/work/java/gradle-ls" ]; then
    cp -a "$stock/seed/work/java/gradle-ls" "$profile/extensions/work/java/"
fi
vue_work="$profile/extensions/work/vue"
install -d "$vue_work"
if [ ! -e "$vue_work/node_modules" ] && [ ! -L "$vue_work/node_modules" ]; then
    ln -s "$stock/npm/node_modules" "$vue_work/node_modules"
fi
exec /usr/libexec/zedg --zed /usr/bin/zedg --user-data-dir "$profile" "$@"
