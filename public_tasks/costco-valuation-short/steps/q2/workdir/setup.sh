#!/usr/bin/env bash
# Runs before question 2: snapshot the question 1 delivery folder so grading can check the original v1, then delete this script.
set -euo pipefail
SRC="/workspace/Costco_Task_Environment/08_Workspace"
SNAP="/var/lib/costco-grading/stage1"
rm -rf "$SNAP"
mkdir -p "$SNAP"
if [ -d "$SRC" ]; then
  cp -a "$SRC" "$SNAP/08_Workspace"
else
  mkdir -p "$SNAP/08_Workspace"
fi
(cd "$SNAP" && find 08_Workspace -type f -print0 | sort -z | xargs -0 -r sha256sum > manifest.sha256)
find "$SNAP" -type d -exec chmod 0755 {} +
find "$SNAP" -type f -exec chmod 0444 {} +
rm -f -- "$0"
