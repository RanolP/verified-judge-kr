#!/bin/sh
# 소득 구분 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit20/calibration.tsv VerifiedJudgeKr/PIT/IncomeClassCalibration.lean \
  VerifiedJudgeKr.PIT.IncomeClass VJK.PIT.IncomeClass.Calibration calibrated \
  "소득 구분 보정용 판례 (2000~2014년 선고)" scripts/pit20/calibration_fail.txt \
  literal scripts/pit20/calibration_literal_fail.txt
if [ -f scripts/pit20/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit20/validation.tsv VerifiedJudgeKr/PIT/IncomeClassValidation.lean \
  VerifiedJudgeKr.PIT.IncomeClass VJK.PIT.IncomeClass.Validation calibrated \
  "소득 구분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit20/validation_fail.txt \
  literal scripts/pit20/validation_literal_fail.txt
fi
if [ -f scripts/pit20/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit20/holdout.tsv VerifiedJudgeKr/PIT/IncomeClassHoldout.lean \
  VerifiedJudgeKr.PIT.IncomeClass VJK.PIT.IncomeClass.Holdout calibrated \
  "소득 구분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit20/holdout_fail.txt \
  literal scripts/pit20/holdout_literal_fail.txt
fi
