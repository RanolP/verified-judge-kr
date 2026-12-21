#!/bin/sh
# 부가가치세 납세의무자(사업자) 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/vat3/calibration.tsv VerifiedJudgeKr/VAT/TaxpayerCalibration.lean \
  VerifiedJudgeKr.VAT.Taxpayer VJK.VAT.Taxpayer.Calibration calibrated \
  "부가가치세 납세의무자(사업자) 보정용 판례 (2000~2014년 선고)" scripts/vat3/calibration_fail.txt \
  literal scripts/vat3/calibration_literal_fail.txt
if [ -f scripts/vat3/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat3/validation.tsv VerifiedJudgeKr/VAT/TaxpayerValidation.lean \
  VerifiedJudgeKr.VAT.Taxpayer VJK.VAT.Taxpayer.Validation calibrated \
  "부가가치세 납세의무자(사업자) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/vat3/validation_fail.txt \
  literal scripts/vat3/validation_literal_fail.txt
fi
if [ -f scripts/vat3/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat3/holdout.tsv VerifiedJudgeKr/VAT/TaxpayerHoldout.lean \
  VerifiedJudgeKr.VAT.Taxpayer VJK.VAT.Taxpayer.Holdout calibrated \
  "부가가치세 납세의무자(사업자) hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/vat3/holdout_fail.txt \
  literal scripts/vat3/holdout_literal_fail.txt
fi
