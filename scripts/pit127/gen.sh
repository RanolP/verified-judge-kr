#!/bin/sh
# 원천징수 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit127/calibration.tsv VerifiedJudgeKr/PIT/WithholdingCalibration.lean \
  VerifiedJudgeKr.PIT.Withholding VJK.PIT.Withholding.Calibration calibrated \
  "원천징수 보정용 판례 (2000~2014년 선고)" scripts/pit127/calibration_fail.txt \
  literal scripts/pit127/calibration_literal_fail.txt
if [ -f scripts/pit127/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit127/validation.tsv VerifiedJudgeKr/PIT/WithholdingValidation.lean \
  VerifiedJudgeKr.PIT.Withholding VJK.PIT.Withholding.Validation calibrated \
  "원천징수 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit127/validation_fail.txt \
  literal scripts/pit127/validation_literal_fail.txt
fi
if [ -f scripts/pit127/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit127/holdout.tsv VerifiedJudgeKr/PIT/WithholdingHoldout.lean \
  VerifiedJudgeKr.PIT.Withholding VJK.PIT.Withholding.Holdout calibrated \
  "원천징수 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit127/holdout_fail.txt \
  literal scripts/pit127/holdout_literal_fail.txt
fi
