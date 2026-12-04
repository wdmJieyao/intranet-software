#!/bin/bash
set -euo pipefail

fail() { printf 'ZedG: %s\n' "$*" >&2; exit 1; }

bundle=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
runtime=$bundle/runtime
proot=$bundle/proot
[ "$(uname -m)" = x86_64 ] || fail '此离线包要求 x86_64。'
[ -x "$proot" ] && [ -x "$runtime/usr/bin/zedg" ] || fail '请把整个压缩包解压到本地磁盘后再运行。'
case "$bundle${HOME:?}" in *:*) fail '安装目录和 HOME 路径不能包含冒号。';; esac

umask 077
cwd=$(pwd -P)

binds=(-b /dev -b /proc -b /sys -b "$HOME")
visible_dirs=("$HOME")
extra_dirs=()
# Surface host project directories to the editor's file picker. Keep guest
# system paths and the bundled SDKs visible at their original locations.
for path in /* /opt/* /var/{opt,srv,tmp,www} /run/media; do
    case "$path" in
        *:*|/boot|/bin|/sbin|/lib*|/usr|/etc|/dev|/proc|/sys|/root|/run|/tmp|/var|/lost+found|/opt) continue ;;
        /opt/*) [ ! -e "$runtime$path" ] && [ ! -L "$runtime$path" ] || continue ;;
    esac
    if [ -d "$path" ] && [ -x "$path" ]; then
        binds+=(-b "$path:$path!")
        visible_dirs+=("$path")
    fi
done
for path in /tmp/.X11-unix /etc/hosts /etc/resolv.conf /etc/localtime /etc/passwd /etc/group; do
    if [ -e "$path" ]; then binds+=(-b "$path"); fi
done
if [ -n "${XDG_RUNTIME_DIR:-}" ] && [ -d "$XDG_RUNTIME_DIR" ]; then
    binds+=(-b "$XDG_RUNTIME_DIR")
fi
if [ -n "${XAUTHORITY:-}" ] && [ -r "$XAUTHORITY" ]; then
    binds+=(-b "$XAUTHORITY")
fi
case "$cwd" in
    *:*|/|/usr|/usr/*|/bin|/bin/*|/sbin|/sbin/*|/lib*|/opt|/opt/jdk25*|/opt/jdtls*|/opt/node*|/opt/maven*|/opt/gradle*|/opt/zedg-offline*|/etc|/etc/*|/dev|/dev/*|/proc|/proc/*|/sys|/sys/*) cwd=$HOME ;;
    *) ;;
esac

bind_dir() {
    local path=$1 existing
    case "$path" in
        *:*|/|/opt|/opt/jdk25*|/opt/jdtls*|/opt/node*|/opt/maven*|/opt/gradle*|/opt/zedg-offline*|/bin|/bin/*|/sbin|/sbin/*|/usr|/usr/*|/lib*|/etc|/etc/*|/dev|/dev/*|/proc|/proc/*|/sys|/sys/*) fail "无法挂入该目录：$path" ;;
    esac
    for existing in "${visible_dirs[@]}" "${extra_dirs[@]}"; do
        if [[ "$path" == "$existing" || "$path" == "$existing/"* ]]; then return; fi
    done
    binds+=(-b "$path")
    extra_dirs+=("$path")
}

mode=auto
while :; do
    case "${1:-}" in
        --bind)
            [ "$#" -ge 2 ] && [[ "$2" == /* ]] && [ -d "$2" ] || fail '--bind 需要一个现有的绝对目录。'
            bind_dir "$(cd -- "$2" && pwd -P)"
            shift 2 ;;
        --maven) mode=maven; shift ;;
        --gradle) mode=gradle; shift ;;
        *) break ;;
    esac
done

# Resolve project arguments on the host before the editor enters PRoot.
action=${1:-}
arguments=()
if [ "$action" != --shell ]; then
    skip_value=false
    for argument in "$@"; do
        if $skip_value; then
            arguments+=("$argument")
            skip_value=false
            continue
        fi
        case "$argument" in
            --user-data-dir|--zed|--dev-server-token|--completions)
                arguments+=("$argument"); skip_value=true; continue ;;
            -*) arguments+=("$argument"); continue ;;
        esac
        path=$argument
        position=
        if [ ! -e "$path" ] && [[ "$path" =~ ^(.*)(:[0-9]+:[0-9]+)$ ]]; then
            path=${BASH_REMATCH[1]}
            position=${BASH_REMATCH[2]}
        elif [ ! -e "$path" ] && [[ "$path" =~ ^(.*)(:[0-9]+)$ ]]; then
            path=${BASH_REMATCH[1]}
            position=${BASH_REMATCH[2]}
        fi
        if [ -e "$path" ]; then
            path=$(realpath -e -- "$path")
            directory=$path
            if [ ! -d "$directory" ]; then directory=${path%/*}; fi
            bind_dir "$directory"
            argument=$path$position
        fi
        arguments+=("$argument")
    done
fi
if [ "$cwd" = "$bundle" ]; then cwd=$HOME; fi
bind_dir "$cwd"

profile=${XDG_DATA_HOME:-$HOME/.local/share}/zedg-kylin-offline-v3/$mode
if [ "${#extra_dirs[@]}" -gt 0 ]; then
    key=$(printf '%s\0' "${extra_dirs[@]}" | sort -zu | sha256sum)
    profile="$profile/${key:0:16}"
fi
profile=${ZEDG_OFFLINE_PROFILE:-$profile}
case "$profile" in /*) ;; *) fail 'ZEDG_OFFLINE_PROFILE 须为绝对路径。';; esac
mkdir -p -- "$profile"
profile=$(cd -- "$profile" && pwd -P)
case "$profile" in *:*) fail '配置目录不能包含冒号。';; esac
binds+=(-b "$profile")

run() {
    env -u LD_PRELOAD -u LD_LIBRARY_PATH -u TMPDIR -u TMP -u TEMP -u WAYLAND_DISPLAY \
        "$proot" -r "$runtime" "${binds[@]}" -w "$cwd" \
        /usr/bin/env PATH=/opt/zedg-offline/build-bin:/opt/node/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin \
        LD_LIBRARY_PATH=/usr/lib/zedg TMPDIR=/tmp SHELL=/bin/bash \
        VK_DRIVER_FILES=/usr/share/vulkan/icd.d/lvp_icd.json ZED_ALLOW_EMULATED_GPU=1 \
        ZEDG_OFFLINE_PROFILE="$profile" ZEDG_OFFLINE_BUILD_SYSTEM="$mode" "$@"
}

case "$action" in
    --check) run /bin/bash /opt/zedg-offline/check.sh "${arguments[@]:1}"; exit ;;
    --shell) shift; if [ "$#" -gt 0 ]; then run "$@"; else run /bin/bash --noprofile --norc; fi; exit ;;
esac
[ -n "${DISPLAY:-}" ] || fail '找不到 X11 显示。请从麒麟桌面会话运行（Wayland 需要启用 XWayland）。'
run /bin/bash /opt/zedg-offline/start.sh "${arguments[@]}"
