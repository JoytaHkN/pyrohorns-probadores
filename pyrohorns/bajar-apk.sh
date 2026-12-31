#!/usr/bin/env bash
# PyroHorns (P065): en vez de compilar, baja el APK del último run correcto de GitHub Actions del repositorio de la app.
# Uso (entrada android_build): bash pyrohorns/bajar-apk.sh dueño/repo  ->  deja app-descargado.apk
set -euo pipefail
REPO=${1:?dueño/repo}
case "$REPO" in */*) ;; *) echo "repo no válido: $REPO"; exit 1 ;; esac
case "$REPO" in *[!A-Za-z0-9._/-]*|*..*) echo "repo no válido: $REPO"; exit 1 ;; esac
ID=$(gh api "repos/$REPO/actions/artifacts?per_page=100" --jq '[.artifacts[] | select(.expired | not) | select(.name | test("apk"; "i")) | select(.workflow_run.head_branch == "main" or .workflow_run.head_branch == "master")] | sort_by(.created_at) | last | .id // empty')
[ -n "$ID" ] || { echo "No hay un APK reciente en las Actions de $REPO"; exit 1; }
gh api "repos/$REPO/actions/artifacts/$ID/zip" > apk.zip
python3 - <<'PY'
import shutil, zipfile
z = zipfile.ZipFile("apk.zip")
apks = [n for n in z.namelist() if n.endswith(".apk") and not n.startswith(("/", "..")) and "/../" not in n]
if not apks:
    raise SystemExit("el artefacto no trae ningún .apk")
with z.open(apks[0]) as src, open("app-descargado.apk", "wb") as dst:
    shutil.copyfileobj(src, dst)
PY
rm -f apk.zip
echo "APK: artefacto $ID de $REPO"
