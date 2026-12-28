#!/bin/sh
# libs.sh <target folder> — the one library Lite loads at run time, put beside the app: SQLite as WebAssembly (≈ 1.6 MB).
#
# Each build takes the package once from the npm registry, checks it against the SHA-512 written here (the registry's own
# "integrity" of that version) and copies only what a browser needs. No device loads code from another server.
# The whole app (signclip/sign.app, native/libs.sh) also carries Whisper, landmarks, faces, h3 and the map of likeness:
# ≈ 55 MB, read and reckoned on the device after each take. Lite leaves them out; the app finds none and goes on without.
# A new version = the line below with its integrity (npm view <package>@<version> dist.integrity), as in sign.app.
set -eu
out=$1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
url=https://registry.npmjs.org/@sqlite.org/sqlite-wasm/-/sqlite-wasm-3.54.1-build1.tgz
want='foW427VBLJ3G87bsnvQTZCc9zYe0Fq1wH0pz1I6BlKLKXcArIAyTkHtq0iT2llmhcMQt9T/p6l5PpQQh+6O8uQ=='
curl -fsSL --retry 3 -o "$tmp/p.tgz" "$url"
got=$(openssl dgst -sha512 -binary "$tmp/p.tgz" | openssl base64 -A)
if [ "$got" != "$want" ]; then echo "libs: $url is not the file expected"; echo "  got  sha512-$got"; echo "  want sha512-$want"; exit 1; fi
mkdir -p "$tmp/x" "$out/sqlite" && tar -xzf "$tmp/p.tgz" -C "$tmp/x"
for f in dist/index.mjs dist/sqlite3.wasm dist/sqlite3-opfs-async-proxy.js; do cp "$tmp/x/package/$f" "$out/sqlite/"; done
for l in LICENSE LICENSE.md; do if [ -f "$tmp/x/package/$l" ]; then cp "$tmp/x/package/$l" "$out/sqlite/LICENSE"; fi; done # the licence travels with the files
du -sh "$out" | cut -f1
