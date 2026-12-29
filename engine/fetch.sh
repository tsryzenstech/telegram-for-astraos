#!/bin/bash
# The sources of TDLib, at the version the app is made for.
set -euo pipefail; cd "$(dirname "$0")"
REV=61f2c63ee8aa0020f00d1d937b3eefb47a466767
test ! -e td || { echo "engine/td is there already"; exit 1; }
git init -q td; cd td; git remote add origin https://github.com/tdlib/td.git; git fetch -q --depth 1 origin $REV; git checkout -q FETCH_HEAD
