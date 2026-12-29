#!/bin/sh
# sync.sh [folder of signclip/sign] — lay the Lite copy anew into web/. Run from this folder, then commit.
# The code is written in signclip/sign; lite/ in its app folder says which parts are out and why (parts.mjs) and what stands in for
# them (stubs/). This repo only publishes the copy (GitHub Pages). Only what is committed there is copied: web/VERSION names it.
set -e
SRC="${1:-../sign}"
if [ -n "$(git -C "$SRC" status --porcelain)" ]; then echo "$SRC holds changes that are not committed"; exit 1; fi
node "$(ls -d "$SRC"/app*/ | head -1)lite/make.mjs" "$PWD/web"
git -C "$SRC" log -1 --format='%H %cs' > web/VERSION
echo "web/ from $(cat web/VERSION)"
