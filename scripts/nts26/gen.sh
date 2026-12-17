#!/bin/sh
# 국세 부과제척기간 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts26/calibration.tsv VerifiedJudgeKr/NTS/LimitationCalibration.lean \
  VerifiedJudgeKr.NTS.Limitation VJK.NTS.Limitation.Calibration calibrated \
  "국세 부과제척기간 보정용 판례 (2000~2014년 선고)" scripts/nts26/calibration_fail.txt \
  literal scripts/nts26/calibration_literal_fail.txt
if [ -f scripts/nts26/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts26/validation.tsv VerifiedJudgeKr/NTS/LimitationValidation.lean \
  VerifiedJudgeKr.NTS.Limitation VJK.NTS.Limitation.Validation calibrated \
  "국세 부과제척기간 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts26/validation_fail.txt \
  literal scripts/nts26/validation_literal_fail.txt
fi
