#!/bin/sh
# 사치성 재산 중과 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/lux13/calibration.tsv VerifiedJudgeKr/LocalTax/LuxuryCalibration.lean \
  VerifiedJudgeKr.LocalTax.Luxury VJK.LocalTax.Luxury.Calibration calibrated \
  "사치성 재산 중과 보정용 판례 (2000~2014년 선고)" scripts/lux13/calibration_fail.txt \
  literal scripts/lux13/calibration_literal_fail.txt
if [ -f scripts/lux13/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/lux13/validation.tsv VerifiedJudgeKr/LocalTax/LuxuryValidation.lean \
  VerifiedJudgeKr.LocalTax.Luxury VJK.LocalTax.Luxury.Validation calibrated \
  "사치성 재산 중과 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/lux13/validation_fail.txt \
  literal scripts/lux13/validation_literal_fail.txt
fi
if [ -f scripts/lux13/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/lux13/holdout.tsv VerifiedJudgeKr/LocalTax/LuxuryHoldout.lean \
  VerifiedJudgeKr.LocalTax.Luxury VJK.LocalTax.Luxury.Holdout calibrated \
  "사치성 재산 중과 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/lux13/holdout_fail.txt \
  literal scripts/lux13/holdout_literal_fail.txt
fi
