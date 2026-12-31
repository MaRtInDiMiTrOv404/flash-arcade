#!/bin/bash
set -e
rm -rf dist
mkdir -p dist/games dist/ruffle
cp index.html dist/
cp ruffle/ruffle.js ruffle/LICENSE_MIT ruffle/LICENSE_APACHE dist/ruffle/
# цели base64 файлове
for f in games/*.swf.b64; do base64 -d "$f" > "dist/${f%.b64}"; done
# разделени на части base64 файлове (игри и wasm)
for first in games/*.swf.b64.part00 ruffle/*.wasm.b64.part00; do
  base="${first%.part00}"
  cat "$base".part* | base64 -d > "dist/${base%.b64}"
done
echo "build ok:"; find dist -type f | sort
