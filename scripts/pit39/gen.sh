#!/bin/sh
# 소득세법 §39 귀속연도 판례 TSV → Lean. cit40에서 고정한 규칙(VJK.CIT.Timing)을 그대로 적용하는 이전(transfer) 시험. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit39/transfer.tsv VerifiedJudgeKr/PIT/TimingTransfer.lean \
  VerifiedJudgeKr.CIT.Timing VJK.CIT.Timing.TransferPIT39 calibrated \
  "소득세법 귀속연도 판례 (cit40 규칙 고정 후 전부 추출, 이전 시험)" scripts/pit39/transfer_fail.txt \
  literal scripts/pit39/transfer_literal_fail.txt
