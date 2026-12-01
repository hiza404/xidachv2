#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

echo "=== [1/4] Checking required files ==="
for f in index.html fbapp-config.json; do
  if [[ ! -f "$f" ]]; then
    echo "ERROR: Missing required file: $f"
    exit 1
  fi
done

echo "=== [2/4] Validating fbapp-config.json ==="
python3 -c '
import json
with open("fbapp-config.json", "r", encoding="utf-8") as f:
    cfg = json.load(f)
ig = cfg.get("instant_games", {})
assert ig.get("orientation") == "PORTRAIT", "orientation must be PORTRAIT"
assert ig.get("navigation_menu_version") in ("NAV_BAR", "NAV_FLOATING"), "invalid navigation_menu_version"
print("fbapp-config.json OK:", ig)
'

echo "=== [3/4] Validating index.html (HTML + JS syntax) ==="
node -e '
const fs = require("fs");
const vm = require("vm");
const html = fs.readFileSync("index.html", "utf8");
const m = html.match(/<script>([\s\S]*?)<\/script>/i);
if (!m) throw new Error("Main game <script> not found");
new vm.Script(m[1], { filename: "game.js" });
console.log("JavaScript syntax OK!");
'

echo "=== [4/4] Packaging dist/xidach-pho-fb.zip ==="
mkdir -p dist
OUT_ZIP="dist/xidach-pho-fb.zip"
rm -f "$OUT_ZIP"

python3 -c '
import zipfile
with zipfile.ZipFile("dist/xidach-pho-fb.zip", "w", zipfile.ZIP_DEFLATED) as zf:
    zf.write("index.html", arcname="index.html")
    zf.write("fbapp-config.json", arcname="fbapp-config.json")
print("Packaged files at root of dist/xidach-pho-fb.zip:")
with zipfile.ZipFile("dist/xidach-pho-fb.zip", "r") as zf:
    for info in zf.infolist():
        print(f" - {info.filename} ({info.file_size} bytes)")
'

echo ""
echo "✅ BUILD COMPLETE: $ROOT_DIR/$OUT_ZIP"
echo "👉 Next step: Upload $OUT_ZIP directly in Meta Developers -> Instant Games -> Web Hosting."
