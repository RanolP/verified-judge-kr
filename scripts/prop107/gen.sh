#!/bin/sh
# 재산세 납세의무자 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/prop107/calibration.tsv VerifiedJudgeKr/LocalTax/PropertyTaxpayerCalibration.lean \
  VerifiedJudgeKr.LocalTax.PropertyTaxpayer VJK.LocalTax.PropertyTaxpayer.Calibration calibrated \
  "재산세 납세의무자 보정용 판례 (2000~2014년 선고)" scripts/prop107/calibration_fail.txt \
  literal scripts/prop107/calibration_literal_fail.txt
if [ -f scripts/prop107/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/prop107/validation.tsv VerifiedJudgeKr/LocalTax/PropertyTaxpayerValidation.lean \
  VerifiedJudgeKr.LocalTax.PropertyTaxpayer VJK.LocalTax.PropertyTaxpayer.Validation calibrated \
  "재산세 납세의무자 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/prop107/validation_fail.txt \
  literal scripts/prop107/validation_literal_fail.txt
fi
if [ -f scripts/prop107/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/prop107/holdout.tsv VerifiedJudgeKr/LocalTax/PropertyTaxpayerHoldout.lean \
  VerifiedJudgeKr.LocalTax.PropertyTaxpayer VJK.LocalTax.PropertyTaxpayer.Holdout calibrated \
  "재산세 납세의무자 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/prop107/holdout_fail.txt \
  literal scripts/prop107/holdout_literal_fail.txt
fi
