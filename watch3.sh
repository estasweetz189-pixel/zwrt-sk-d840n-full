#!/bin/bash
# 只报结果，不下载任何文件到 NAS
set -u
REPO="estasweetz189-pixel/zwrt-sk-d840n-full"
RUN_ID="47327133900"

for i in $(seq 1 150); do
  read -r STATUS CONCLUSION <<<"$(gh run view "$RUN_ID" --repo "$REPO" --json status,conclusion --jq '.status + " " + .conclusion' 2>/dev/null)"
  [ "$STATUS" = "completed" ] && break
  sleep 120
done

echo "RESULT=${CONCLUSION:-unknown}"
echo "RUN=https://github.com/$REPO/actions/runs/$RUN_ID"
if [ "${CONCLUSION:-}" = "success" ]; then
  TAG=$(gh api "repos/$REPO/releases" --jq '.[0].tag_name')
  echo "RELEASE=https://github.com/$REPO/releases/tag/$TAG"
  gh api "repos/$REPO/releases/tags/$TAG" --jq '.assets[] | .name + " | " + (.size|tostring) + " bytes"'
else
  echo "FAILED_STEP=$(gh run view "$RUN_ID" --repo "$REPO" --json jobs --jq '[.jobs[0].steps[]|select(.conclusion=="failure")|.name]|join(",")')"
fi
