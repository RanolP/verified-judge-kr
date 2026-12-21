#!/bin/sh
# 토지 과세대상 구분 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/ltx106/calibration.tsv VerifiedJudgeKr/LocalTax/PropertyClassCalibration.lean \
  VerifiedJudgeKr.LocalTax.PropertyClass VJK.LocalTax.PropertyClass.Calibration calibrated \
  "토지 과세대상 구분 보정용 판례 (2000~2014년 선고)" scripts/ltx106/calibration_fail.txt \
  literal scripts/ltx106/calibration_literal_fail.txt
if [ -f scripts/ltx106/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/ltx106/validation.tsv VerifiedJudgeKr/LocalTax/PropertyClassValidation.lean \
  VerifiedJudgeKr.LocalTax.PropertyClass VJK.LocalTax.PropertyClass.Validation calibrated \
  "토지 과세대상 구분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/ltx106/validation_fail.txt \
  literal scripts/ltx106/validation_literal_fail.txt
fi
if [ -f scripts/ltx106/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/ltx106/holdout.tsv VerifiedJudgeKr/LocalTax/PropertyClassHoldout.lean \
  VerifiedJudgeKr.LocalTax.PropertyClass VJK.LocalTax.PropertyClass.Holdout calibrated \
  "토지 과세대상 구분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/ltx106/holdout_fail.txt \
  literal scripts/ltx106/holdout_literal_fail.txt
fi
