#!/bin/sh
# 면세 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/vat26/calibration.tsv VerifiedJudgeKr/VAT/ExemptCalibration.lean \
  VerifiedJudgeKr.VAT.Exempt VJK.VAT.Exempt.Calibration calibrated \
  "면세 보정용 판례 (2000~2014년 선고)" scripts/vat26/calibration_fail.txt \
  literal scripts/vat26/calibration_literal_fail.txt
if [ -f scripts/vat26/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat26/validation.tsv VerifiedJudgeKr/VAT/ExemptValidation.lean \
  VerifiedJudgeKr.VAT.Exempt VJK.VAT.Exempt.Validation calibrated \
  "면세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/vat26/validation_fail.txt \
  literal scripts/vat26/validation_literal_fail.txt
fi
if [ -f scripts/vat26/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat26/holdout.tsv VerifiedJudgeKr/VAT/ExemptHoldout.lean \
  VerifiedJudgeKr.VAT.Exempt VJK.VAT.Exempt.Holdout calibrated \
  "면세 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/vat26/holdout_fail.txt \
  literal scripts/vat26/holdout_literal_fail.txt
fi
