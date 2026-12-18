#!/bin/sh
# 증여세 과세대상 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/gift2/calibration.tsv VerifiedJudgeKr/Gift/ScopeCalibration.lean \
  VerifiedJudgeKr.Gift.Scope VJK.Gift.Scope.Calibration calibrated \
  "증여세 과세대상 보정용 판례 (2000~2014년 선고)" scripts/gift2/calibration_fail.txt \
  literal scripts/gift2/calibration_literal_fail.txt
if [ -f scripts/gift2/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift2/validation.tsv VerifiedJudgeKr/Gift/ScopeValidation.lean \
  VerifiedJudgeKr.Gift.Scope VJK.Gift.Scope.Validation calibrated \
  "증여세 과세대상 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/gift2/validation_fail.txt \
  literal scripts/gift2/validation_literal_fail.txt
fi
if [ -f scripts/gift2/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift2/holdout.tsv VerifiedJudgeKr/Gift/ScopeHoldout.lean \
  VerifiedJudgeKr.Gift.Scope VJK.Gift.Scope.Holdout calibrated \
  "증여세 과세대상 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/gift2/holdout_fail.txt \
  literal scripts/gift2/holdout_literal_fail.txt
fi
