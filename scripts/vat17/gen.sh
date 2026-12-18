#!/bin/sh
# 부가가치세 매입세액 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/vat17/calibration.tsv VerifiedJudgeKr/VAT/InputTaxCalibration.lean \
  VerifiedJudgeKr.VAT.InputTax VJK.VAT.InputTax.Calibration calibrated \
  "부가가치세 매입세액 보정용 판례 (2000~2014년 선고)" scripts/vat17/calibration_fail.txt \
  literal scripts/vat17/calibration_literal_fail.txt
if [ -f scripts/vat17/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat17/validation.tsv VerifiedJudgeKr/VAT/InputTaxValidation.lean \
  VerifiedJudgeKr.VAT.InputTax VJK.VAT.InputTax.Validation calibrated \
  "부가가치세 매입세액 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/vat17/validation_fail.txt \
  literal scripts/vat17/validation_literal_fail.txt
fi
