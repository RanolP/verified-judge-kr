#!/bin/sh
# 손금 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit19/calibration.tsv VerifiedJudgeKr/CIT/DeductionCalibration.lean \
  VerifiedJudgeKr.CIT.Deduction VJK.CIT.Deduction.Calibration calibrated \
  "손금 보정용 판례 (2000~2014년 선고)" scripts/cit19/calibration_fail.txt \
  literal scripts/cit19/calibration_literal_fail.txt
if [ -f scripts/cit19/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit19/validation.tsv VerifiedJudgeKr/CIT/DeductionValidation.lean \
  VerifiedJudgeKr.CIT.Deduction VJK.CIT.Deduction.Validation calibrated \
  "손금 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit19/validation_fail.txt \
  literal scripts/cit19/validation_literal_fail.txt
fi
if [ -f scripts/cit19/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit19/holdout.tsv VerifiedJudgeKr/CIT/DeductionHoldout.lean \
  VerifiedJudgeKr.CIT.Deduction VJK.CIT.Deduction.Holdout calibrated \
  "손금 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit19/holdout_fail.txt \
  literal scripts/cit19/holdout_literal_fail.txt
fi
