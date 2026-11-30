#!/usr/bin/env bash
# Downloads the in-browser background-removal model (IS-Net, quantised) and the
# ONNX runtime it needs into app/bg/, matching app/bg/resources.json.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
(cd "$tmp" && npm pack @imgly/background-removal-data@1.4.5 >/dev/null && tar xzf ./*.tgz)
python3 - "$tmp/package/dist" app/bg <<'PY'
import json, shutil, sys
src, dst = sys.argv[1], sys.argv[2]
res = json.load(open(f"{dst}/resources.json"))
for entry in res.values():
    for c in entry["chunks"]:
        shutil.copy(f"{src}/{c['hash'].removesuffix('.wasm')}", f"{dst}/{c['hash']}")
print("model files ready in", dst)
PY
rm -rf "$tmp"
