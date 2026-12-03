#!/bin/bash
set -euo pipefail
bundle=$(cd -- "$1" && pwd -P)
test -x "$bundle/start-zedg.sh"
scratch=$(mktemp -d "${TMPDIR:-${XDG_CACHE_HOME:-$HOME/.cache}}/zedg-test.XXXXXXXX")
trap 'find "$scratch" -depth -delete' EXIT
cd -- "$scratch"
start="$bundle/start-zedg.sh"
"$start" --shell git init -q git-data
printf 'offline\n' > git-data/sample.txt
"$start" --shell git -C git-data add sample.txt
"$start" --shell git -C git-data -c user.name=Test -c user.email=smoke@example.invalid commit -qm 'offline git'
test "$("$start" --shell git -C git-data log -1 --format=%s)" = 'offline git'
"$start" --shell svnadmin create "$scratch/svn-data"
"$start" --shell svn checkout -q "file://$scratch/svn-data" "$scratch/checkout"
printf 'offline\n' > checkout/sample.txt
"$start" --shell svn add checkout/sample.txt >/dev/null
"$start" --shell svn commit -q -m 'offline svn' checkout
"$start" --shell svn log -r HEAD "$scratch/checkout" | grep -Fxq 'offline svn'
printf '%s\n' 'Local Git and SVN checkout/commit verified.'
