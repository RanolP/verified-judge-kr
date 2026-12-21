#!/bin/sh
# 양도소득세 세율 구분 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit104/calibration.tsv VerifiedJudgeKr/PIT/RateCalibration.lean \
  VerifiedJudgeKr.PIT.Rate VJK.PIT.Rate.Calibration calibrated \
  "양도소득세 세율 구분 보정용 판례 (2000~2014년 선고)" scripts/pit104/calibration_fail.txt \
  literal scripts/pit104/calibration_literal_fail.txt
if [ -f scripts/pit104/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit104/validation.tsv VerifiedJudgeKr/PIT/RateValidation.lean \
  VerifiedJudgeKr.PIT.Rate VJK.PIT.Rate.Validation calibrated \
  "양도소득세 세율 구분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit104/validation_fail.txt \
  literal scripts/pit104/validation_literal_fail.txt
fi
if [ -f scripts/pit104/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit104/holdout.tsv VerifiedJudgeKr/PIT/RateHoldout.lean \
  VerifiedJudgeKr.PIT.Rate VJK.PIT.Rate.Holdout calibrated \
  "양도소득세 세율 구분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit104/holdout_fail.txt \
  literal scripts/pit104/holdout_literal_fail.txt
fi
