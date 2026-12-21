#!/bin/sh
# 추계과세 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit80/calibration.tsv VerifiedJudgeKr/PIT/EstimateCalibration.lean \
  VerifiedJudgeKr.PIT.Estimate VJK.PIT.Estimate.Calibration calibrated \
  "추계과세 보정용 판례 (2000~2014년 선고)" scripts/pit80/calibration_fail.txt \
  literal scripts/pit80/calibration_literal_fail.txt
if [ -f scripts/pit80/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit80/validation.tsv VerifiedJudgeKr/PIT/EstimateValidation.lean \
  VerifiedJudgeKr.PIT.Estimate VJK.PIT.Estimate.Validation calibrated \
  "추계과세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit80/validation_fail.txt \
  literal scripts/pit80/validation_literal_fail.txt
fi
if [ -f scripts/pit80/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit80/holdout.tsv VerifiedJudgeKr/PIT/EstimateHoldout.lean \
  VerifiedJudgeKr.PIT.Estimate VJK.PIT.Estimate.Holdout calibrated \
  "추계과세 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit80/holdout_fail.txt \
  literal scripts/pit80/holdout_literal_fail.txt
fi
