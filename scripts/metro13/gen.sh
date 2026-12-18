#!/bin/sh
# 대도시 법인 중과 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/metro13/calibration.tsv VerifiedJudgeKr/LocalTax/MetroCalibration.lean \
  VerifiedJudgeKr.LocalTax.Metro VJK.LocalTax.Metro.Calibration calibrated \
  "대도시 법인 중과 보정용 판례 (2000~2014년 선고)" scripts/metro13/calibration_fail.txt \
  literal scripts/metro13/calibration_literal_fail.txt
if [ -f scripts/metro13/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/metro13/validation.tsv VerifiedJudgeKr/LocalTax/MetroValidation.lean \
  VerifiedJudgeKr.LocalTax.Metro VJK.LocalTax.Metro.Validation calibrated \
  "대도시 법인 중과 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/metro13/validation_fail.txt \
  literal scripts/metro13/validation_literal_fail.txt
fi
if [ -f scripts/metro13/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/metro13/holdout.tsv VerifiedJudgeKr/LocalTax/MetroHoldout.lean \
  VerifiedJudgeKr.LocalTax.Metro VJK.LocalTax.Metro.Holdout calibrated \
  "대도시 법인 중과 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/metro13/holdout_fail.txt \
  literal scripts/metro13/holdout_literal_fail.txt
fi
