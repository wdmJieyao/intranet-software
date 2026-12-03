#!/bin/bash
set -euo pipefail
if [ "$#" -ne 2 ]; then
    printf 'Usage: %s PREPARED_BUNDLE_DIR OUTPUT_ARCHIVE\n' "$0" >&2
    exit 2
fi

bundle=$(cd -- "$1" && pwd -P)
output=$(realpath -m -- "$2")
test -x "$bundle/start-zedg.sh"
test -x "$bundle/proot"
test -x "$bundle/runtime/usr/bin/zedg"
test -s "$bundle/README.md"
cd -- "$(dirname -- "$bundle")"
name=${bundle##*/}
tar -czf "$output.part" --owner=0 --group=0 --numeric-owner \
    --exclude="$name/runtime/home/*" --exclude="$name/runtime/root/*" \
    --exclude="$name/runtime/etc/*shadow*" --exclude="$name/runtime/etc/*passwd-" \
    --exclude="$name/runtime/etc/*group-" --exclude="$name/runtime/etc/ssh/ssh_host_*" \
    --exclude="$name/runtime/dev/*" --exclude="$name/runtime/proc/*" --exclude="$name/runtime/sys/*" \
    --exclude="$name/runtime/var/cache/apt/*" --exclude="$name/runtime/var/lib/apt/lists/*" \
    --exclude="$name/runtime/var/log/*" --exclude="$name/runtime/tmp/*" \
    --exclude="$name/runtime/var/tmp/*" --exclude="$name/runtime/run/*" \
    -- "$name"
mv -- "$output.part" "$output"
