#!/bin/sh
# 국세 경정청구 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts45/calibration.tsv VerifiedJudgeKr/NTS/RefundCalibration.lean \
  VerifiedJudgeKr.NTS.Refund VJK.NTS.Refund.Calibration calibrated \
  "국세 경정청구 보정용 판례 (2000~2014년 선고)" scripts/nts45/calibration_fail.txt \
  literal scripts/nts45/calibration_literal_fail.txt
if [ -f scripts/nts45/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts45/validation.tsv VerifiedJudgeKr/NTS/RefundValidation.lean \
  VerifiedJudgeKr.NTS.Refund VJK.NTS.Refund.Validation calibrated \
  "국세 경정청구 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts45/validation_fail.txt \
  literal scripts/nts45/validation_literal_fail.txt
fi
