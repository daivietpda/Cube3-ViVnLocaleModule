#!/usr/bin/env bash
# build.sh: module/ -> dist/<id>-<version>.zip (flashable Magisk zip, META-INF installer included)
# Reproducible: fixed file order, timestamps and permissions, so the same source gives the same SHA-256.
# Works on Linux, macOS, WSL and Git Bash; needs python3 (or python).
set -euo pipefail
cd "$(dirname "$0")"

ID=$(sed -n 's/^id=//p' module/module.prop | tr -d '\r')
VER=$(sed -n 's/^version=//p' module/module.prop | tr -d '\r')
[ -n "$ID" ] && [ -n "$VER" ] || { echo "Missing id/version in module/module.prop" >&2; exit 1; }
if grep -rlI $'\r' module >/dev/null; then echo "CRLF line endings in module/ (Magisk scripts need LF)" >&2; exit 1; fi
OUT="dist/${ID//_/-}-$VER.zip"
mkdir -p dist
rm -f "$OUT"

PY=""
for c in python3 python; do
  if "$c" -c "" >/dev/null 2>&1; then PY=$c; break; fi
done
[ -n "$PY" ] || { echo "need python3" >&2; exit 1; }
"$PY" - module "$OUT" <<'PYEOF'
import os, sys, zipfile
src, out = sys.argv[1], sys.argv[2]
EXEC = {"META-INF/com/google/android/update-binary"}
paths = []
for root, _, files in os.walk(src):
    for f in files:
        full = os.path.join(root, f)
        paths.append((os.path.relpath(full, src).replace(os.sep, "/"), full))
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as z:
    for rel, full in sorted(paths):
        info = zipfile.ZipInfo(rel, date_time=(2026, 1, 1, 0, 0, 0))
        mode = 0o755 if rel in EXEC or rel.endswith(".sh") else 0o644
        info.external_attr = (0o100000 | mode) << 16
        info.compress_type = zipfile.ZIP_DEFLATED
        with open(full, "rb") as fh:
            z.writestr(info, fh.read(), compresslevel=9)
PYEOF
ls -la "$OUT"
