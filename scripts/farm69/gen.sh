#!/bin/sh
# 자경농지 감면 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/farm69/calibration.tsv VerifiedJudgeKr/PIT/FarmCalibration.lean \
  VerifiedJudgeKr.PIT.Farm VJK.PIT.Farm.Calibration calibrated \
  "자경농지 감면 보정용 판례 (2000~2014년 선고)" scripts/farm69/calibration_fail.txt \
  literal scripts/farm69/calibration_literal_fail.txt
if [ -f scripts/farm69/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/farm69/validation.tsv VerifiedJudgeKr/PIT/FarmValidation.lean \
  VerifiedJudgeKr.PIT.Farm VJK.PIT.Farm.Validation calibrated \
  "자경농지 감면 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/farm69/validation_fail.txt \
  literal scripts/farm69/validation_literal_fail.txt
fi
if [ -f scripts/farm69/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/farm69/holdout.tsv VerifiedJudgeKr/PIT/FarmHoldout.lean \
  VerifiedJudgeKr.PIT.Farm VJK.PIT.Farm.Holdout calibrated \
  "자경농지 감면 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/farm69/holdout_fail.txt \
  literal scripts/farm69/holdout_literal_fail.txt
fi
