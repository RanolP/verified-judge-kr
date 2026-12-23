#!/bin/sh
# 영역 마무리: 대장 재생성·집계·옛 파일 삭제 → lake build. 사용: scripts/ledger/finish.sh <영역> [<영역> …]
set -e
export PATH=/home/user/lean/lean-4.15.0-linux/bin:$PATH
python3 scripts/ledger/finalize.py "$@"
lake build 2>&1 | grep -v "^⚠\|^✔\|^ℹ\|Build completed" | head -60
