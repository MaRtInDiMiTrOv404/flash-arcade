#!/bin/bash
set -e
rm -rf dist
mkdir -p dist/games dist/ruffle
cp index.html dist/
cp ruffle/ruffle.js ruffle/LICENSE_MIT ruffle/LICENSE_APACHE dist/ruffle/
for f in games/*.swf.b64; do base64 -d "$f" > "dist/${f%.b64}"; done
for f in ruffle/*.wasm.b64; do base64 -d "$f" > "dist/${f%.b64}"; done
echo "build ok:"; find dist -type f | sort
