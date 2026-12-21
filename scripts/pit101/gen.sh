#!/bin/sh
# 소득세법 부당행위계산 부인 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit101/calibration.tsv VerifiedJudgeKr/PIT/UnfairCalibration.lean \
  VerifiedJudgeKr.PIT.Unfair VJK.PIT.Unfair.Calibration calibrated \
  "소득세법 부당행위계산 부인 보정용 판례 (2000~2014년 선고)" scripts/pit101/calibration_fail.txt \
  literal scripts/pit101/calibration_literal_fail.txt
if [ -f scripts/pit101/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit101/validation.tsv VerifiedJudgeKr/PIT/UnfairValidation.lean \
  VerifiedJudgeKr.PIT.Unfair VJK.PIT.Unfair.Validation calibrated \
  "소득세법 부당행위계산 부인 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit101/validation_fail.txt \
  literal scripts/pit101/validation_literal_fail.txt
fi
if [ -f scripts/pit101/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit101/holdout.tsv VerifiedJudgeKr/PIT/UnfairHoldout.lean \
  VerifiedJudgeKr.PIT.Unfair VJK.PIT.Unfair.Holdout calibrated \
  "소득세법 부당행위계산 부인 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit101/holdout_fail.txt \
  literal scripts/pit101/holdout_literal_fail.txt
fi
