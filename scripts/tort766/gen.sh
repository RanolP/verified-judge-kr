#!/bin/sh
# 불법행위 손해배상청구권 소멸시효 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/tort766/calibration.tsv VerifiedJudgeKr/Civil/TortLimitationCalibration.lean \
  VerifiedJudgeKr.Civil.TortLimitation VJK.Civil.TortLimitation.Calibration calibrated \
  "불법행위 손해배상청구권 소멸시효 보정용 판례 (2000~2014년 선고)" scripts/tort766/calibration_fail.txt \
  literal scripts/tort766/calibration_literal_fail.txt
if [ -f scripts/tort766/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/tort766/validation.tsv VerifiedJudgeKr/Civil/TortLimitationValidation.lean \
  VerifiedJudgeKr.Civil.TortLimitation VJK.Civil.TortLimitation.Validation calibrated \
  "불법행위 손해배상청구권 소멸시효 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/tort766/validation_fail.txt \
  literal scripts/tort766/validation_literal_fail.txt
fi
if [ -f scripts/tort766/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/tort766/holdout.tsv VerifiedJudgeKr/Civil/TortLimitationHoldout.lean \
  VerifiedJudgeKr.Civil.TortLimitation VJK.Civil.TortLimitation.Holdout calibrated \
  "불법행위 손해배상청구권 소멸시효 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/tort766/holdout_fail.txt \
  literal scripts/tort766/holdout_literal_fail.txt
fi
