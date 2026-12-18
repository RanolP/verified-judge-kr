#!/bin/sh
# 영세율 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/vat21/calibration.tsv VerifiedJudgeKr/VAT/ZeroRateCalibration.lean \
  VerifiedJudgeKr.VAT.ZeroRate VJK.VAT.ZeroRate.Calibration calibrated \
  "영세율 보정용 판례 (2000~2014년 선고)" scripts/vat21/calibration_fail.txt \
  literal scripts/vat21/calibration_literal_fail.txt
if [ -f scripts/vat21/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat21/validation.tsv VerifiedJudgeKr/VAT/ZeroRateValidation.lean \
  VerifiedJudgeKr.VAT.ZeroRate VJK.VAT.ZeroRate.Validation calibrated \
  "영세율 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/vat21/validation_fail.txt \
  literal scripts/vat21/validation_literal_fail.txt
fi
if [ -f scripts/vat21/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat21/holdout.tsv VerifiedJudgeKr/VAT/ZeroRateHoldout.lean \
  VerifiedJudgeKr.VAT.ZeroRate VJK.VAT.ZeroRate.Holdout calibrated \
  "영세율 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/vat21/holdout_fail.txt \
  literal scripts/vat21/holdout_literal_fail.txt
fi
