#!/bin/bash
# pack.sh OUT.apkg KEY [SYSTEM...]: the app for astraOS, with the engine for these systems (without a
# name: linux-x86_64 and linux-aarch64, the two kinds of processors of astraOS). The engines are taken from
# the last run of the workflow "engine": engine-x86_64 and engine-aarch64, unpacked in build/.
# APKG is the tool that packs apps (from the repository of astraOS, two folders up beside this one).
set -e; cd "$(dirname "$0")"; out=$1; key=$2; shift 2; [ $# -gt 0 ] || set -- linux-x86_64 linux-aarch64; e=telegram-engine
d=$(mktemp -d); trap 'rm -r "$d"' EXIT; mkdir -p "$d/app/bin"; cp -R app/app.json app/icon.png app/lang app/src "$d/app/"; [ ! -d app/bin ] || cp -R app/bin/. "$d/app/bin/"
for s; do b=build/engine-${s#linux-}; [ -f "$b/$e" ] || { echo "no engine for $s in $b"; exit 1; }; mkdir -p "$d/app/bin/$s"; cp "$b/$e" "$d/app/bin/$s/"; chmod 755 "$d/app/bin/$s/$e"; l=$b/licences; done
# the key of the app, if there is one: without it the app asks for one at the first start
[ ! -f app/api.json ] || cp app/api.json "$d/app/bin/api.json"
# the licences of all that is in it, as one text
find "$l" -type f ! -name '*.crate' ! -name '*.toml' | LC_ALL=C sort | while read -r f; do printf '\n======== %s ========\n\n' "${f#"$l"/}"; cat "$f"; done > "$d/app/bin/LICENCES.txt"
"${APKG:-../../astraos/target/release/apkg}" pack "$d/app" -k "$key" -o "$out"
