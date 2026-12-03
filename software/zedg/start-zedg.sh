#!/bin/bash
set -euo pipefail

fail() { printf 'ZedG: %s\n' "$*" >&2; exit 1; }

bundle=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
runtime=$bundle/runtime
proot=$bundle/proot
[ "$(uname -m)" = x86_64 ] || fail '此离线包要求 x86_64。'
[ -x "$proot" ] && [ -x "$runtime/usr/bin/zedg" ] || fail '请把整个压缩包解压到本地磁盘后再运行。'
case "$bundle${HOME:?}" in *:*) fail '安装目录和 HOME 路径不能包含冒号。';; esac

profile=${ZEDG_OFFLINE_PROFILE:-${XDG_DATA_HOME:-$HOME/.local/share}/zedg-kylin-offline}
case "$profile" in /*) ;; *) fail 'ZEDG_OFFLINE_PROFILE 须为绝对路径。';; esac
case "$profile" in *:*) fail '配置目录不能包含冒号。';; esac
umask 077
mkdir -p -- "$profile"
profile=$(cd -- "$profile" && pwd -P)
cwd=$(pwd -P)
case "$profile$cwd" in *:*) fail '配置目录和当前目录不能包含冒号。';; esac

binds=(-b /dev -b /proc -b /sys -b "$HOME" -b "$profile")
for path in /home /mnt /media /data /tmp/.X11-unix /etc/hosts /etc/resolv.conf /etc/localtime /etc/passwd /etc/group; do
    if [ -e "$path" ]; then binds+=(-b "$path"); fi
done
if [ -n "${XDG_RUNTIME_DIR:-}" ] && [ -d "$XDG_RUNTIME_DIR" ]; then
    binds+=(-b "$XDG_RUNTIME_DIR")
fi
if [ -n "${XAUTHORITY:-}" ] && [ -r "$XAUTHORITY" ]; then
    binds+=(-b "$XAUTHORITY")
fi
case "$cwd" in
    /|/usr|/usr/*|/bin|/bin/*|/lib*|/opt|/etc|/etc/*|/dev|/dev/*|/proc|/proc/*|/sys|/sys/*) cwd=$HOME ;;
    *) binds+=(-b "$cwd") ;;
esac
while [ "${1:-}" = --bind ]; do
    [ "$#" -ge 2 ] && [ -d "$2" ] || fail '--bind 需要一个现有的绝对目录。'
    case "$2" in
        /*) path=$(cd -- "$2" && pwd -P) ;;
        *) fail '--bind 需要绝对目录。' ;;
    esac
    case "$path" in
        *:*|/|/opt|/opt/jdk25*|/opt/jdtls*|/opt/node*|/opt/zedg-offline*|/bin*|/usr*|/lib*|/etc*|/dev*|/proc*|/sys*) fail '该路径会覆盖包内运行库。' ;;
    esac
    binds+=(-b "$path")
    shift 2
done

run() {
    env -u LD_PRELOAD -u LD_LIBRARY_PATH -u TMPDIR -u TMP -u TEMP -u WAYLAND_DISPLAY \
        "$proot" -r "$runtime" "${binds[@]}" -w "$cwd" \
        /usr/bin/env PATH=/opt/node/bin:/opt/maven/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin \
        LD_LIBRARY_PATH=/usr/lib/zedg TMPDIR=/tmp SHELL=/bin/bash \
        VK_DRIVER_FILES=/usr/share/vulkan/icd.d/lvp_icd.json ZED_ALLOW_EMULATED_GPU=1 \
        ZEDG_OFFLINE_PROFILE="$profile" "$@"
}

case "${1:-}" in
    --check) run /bin/bash /opt/zedg-offline/check.sh; exit ;;
    --shell) shift; if [ "$#" -gt 0 ]; then run "$@"; else run /bin/bash --noprofile --norc; fi; exit ;;
esac
[ -n "${DISPLAY:-}" ] || fail '找不到 X11 显示。请从麒麟桌面会话运行（Wayland 需要启用 XWayland）。'
run /bin/bash /opt/zedg-offline/start.sh "$@"
