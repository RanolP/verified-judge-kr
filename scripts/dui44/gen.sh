#!/bin/sh
# 음주운전·음주측정거부 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/dui44/calibration.tsv VerifiedJudgeKr/Crim/DrunkDrivingCalibration.lean \
  VerifiedJudgeKr.Crim.DrunkDriving VJK.Crim.DrunkDriving.Calibration calibrated \
  "음주운전·음주측정거부 보정용 판례 (2000~2014년 선고)" scripts/dui44/calibration_fail.txt \
  literal scripts/dui44/calibration_literal_fail.txt
if [ -f scripts/dui44/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/dui44/validation.tsv VerifiedJudgeKr/Crim/DrunkDrivingValidation.lean \
  VerifiedJudgeKr.Crim.DrunkDriving VJK.Crim.DrunkDriving.Validation calibrated \
  "음주운전·음주측정거부 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/dui44/validation_fail.txt \
  literal scripts/dui44/validation_literal_fail.txt
fi
if [ -f scripts/dui44/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/dui44/holdout.tsv VerifiedJudgeKr/Crim/DrunkDrivingHoldout.lean \
  VerifiedJudgeKr.Crim.DrunkDriving VJK.Crim.DrunkDriving.Holdout calibrated \
  "음주운전·음주측정거부 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/dui44/holdout_fail.txt \
  literal scripts/dui44/holdout_literal_fail.txt
fi
