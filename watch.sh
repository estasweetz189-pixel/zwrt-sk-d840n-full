#!/bin/bash
# 监视 ZWRT SK-D840N 云编译，成功后把 Release 产物下载到共享目录
set -u
REPO="estasweetz189-pixel/zwrt-sk-d840n-full"
RUN_ID="47301075897"
DEST="/vol1/1000/光猫路由刷机/SK-D840N-ZWRT-full"
mkdir -p "$DEST"

for i in $(seq 1 150); do
  read -r STATUS CONCLUSION <<<"$(gh run view "$RUN_ID" --repo "$REPO" --json status,conclusion --jq '.status + " " + .conclusion' 2>/dev/null)"
  echo "[$(date '+%F %T')] $STATUS $CONCLUSION"
  [ "$STATUS" = "completed" ] && break
  sleep 120
done

if [ "${CONCLUSION:-}" != "success" ]; then
  echo "BUILD_FAILED conclusion=${CONCLUSION:-unknown}"
  echo "run: https://github.com/$REPO/actions/runs/$RUN_ID"
  gh run view "$RUN_ID" --repo "$REPO" --log-failed 2>/dev/null | tail -40
  exit 1
fi

TAG=$(gh release list --repo "$REPO" --limit 5 --json tagName,createdAt --jq 'sort_by(.createdAt)|reverse|.[0].tagName')
echo "TAG=$TAG"
gh release download "$TAG" --repo "$REPO" --dir "$DEST" --clobber || exit 1
cd "$DEST" || exit 1
if [ -f sha256sums ]; then sha256sum -c sha256sums 2>&1 | tail -20; fi
echo "--- files"
ls -lh "$DEST"
echo "DONE $TAG -> $DEST"
