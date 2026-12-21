#!/bin/sh
# 대손금·대손충당금 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit34/calibration.tsv VerifiedJudgeKr/CIT/BadDebtCalibration.lean \
  VerifiedJudgeKr.CIT.BadDebt VJK.CIT.BadDebt.Calibration calibrated \
  "대손금·대손충당금 보정용 판례 (2000~2014년 선고)" scripts/cit34/calibration_fail.txt \
  literal scripts/cit34/calibration_literal_fail.txt
if [ -f scripts/cit34/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit34/validation.tsv VerifiedJudgeKr/CIT/BadDebtValidation.lean \
  VerifiedJudgeKr.CIT.BadDebt VJK.CIT.BadDebt.Validation calibrated \
  "대손금·대손충당금 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit34/validation_fail.txt \
  literal scripts/cit34/validation_literal_fail.txt
fi
if [ -f scripts/cit34/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit34/holdout.tsv VerifiedJudgeKr/CIT/BadDebtHoldout.lean \
  VerifiedJudgeKr.CIT.BadDebt VJK.CIT.BadDebt.Holdout calibrated \
  "대손금·대손충당금 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit34/holdout_fail.txt \
  literal scripts/cit34/holdout_literal_fail.txt
fi
