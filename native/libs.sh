#!/bin/sh
# libs.sh <target folder> — what Lite loads at run time, put beside the app: SQLite as WebAssembly (≈ 1.6 MB), what Similar
# asks, and H3 (≈ 0.5 MB), the cell of ≈ 250 km² a take was made in (its dune; loaded once the position is known).
#
# Each build takes the packages once from the npm registry, checks them against the SHA-512 written here (the registry's own
# "integrity" of that version) and copies only what a browser needs. No device loads code from another server.
# The whole app (signclip/sign.app, native/libs.sh) also carries Whisper, landmarks, faces and the map of likeness:
# ≈ 67 MB. Lite leaves them out and asks for none (signclip/sign, lite/parts.mjs: MODELS, PARTS).
# A new version = its line below with its integrity (npm view <package>@<version> dist.integrity), as in sign.app.
set -eu
out=$1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

get() { # get <url> <sha512, base64> <folder> <files …>
  url=$1; want=$2; at=$3; shift 3
  curl -fsSL --retry 3 -o "$tmp/$at.tgz" "$url"
  got=$(openssl dgst -sha512 -binary "$tmp/$at.tgz" | openssl base64 -A)
  if [ "$got" != "$want" ]; then echo "libs: $url is not the file expected"; echo "  got  sha512-$got"; echo "  want sha512-$want"; exit 1; fi
  mkdir -p "$tmp/$at" "$out/$at" && tar -xzf "$tmp/$at.tgz" -C "$tmp/$at"
  for f in "$@"; do cp "$tmp/$at/package/$f" "$out/$at/"; done
  for l in LICENSE LICENSE.md; do if [ -f "$tmp/$at/package/$l" ]; then cp "$tmp/$at/package/$l" "$out/$at/LICENSE"; fi; done # the licence travels with the files
}

get https://registry.npmjs.org/@sqlite.org/sqlite-wasm/-/sqlite-wasm-3.54.1-build1.tgz \
  'foW427VBLJ3G87bsnvQTZCc9zYe0Fq1wH0pz1I6BlKLKXcArIAyTkHtq0iT2llmhcMQt9T/p6l5PpQQh+6O8uQ==' sqlite \
  dist/index.mjs dist/sqlite3.wasm dist/sqlite3-opfs-async-proxy.js
get https://registry.npmjs.org/h3-js/-/h3-js-4.5.0.tgz \
  'uKmdPc+DuarnR+XqZxEuWOMw7KzzKROrx3MLeJpFnMOs78S9M5eZ+X5RieS9UcSFQqbeXzbfWuX/W9Pyajinqw==' h3 \
  dist/browser/h3-js.es.js
du -sh "$out" | cut -f1
