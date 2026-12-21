#!/bin/sh
# 배당소득·의제배당 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit17/calibration.tsv VerifiedJudgeKr/PIT/DividendCalibration.lean \
  VerifiedJudgeKr.PIT.Dividend VJK.PIT.Dividend.Calibration calibrated \
  "배당소득·의제배당 보정용 판례 (2000~2014년 선고)" scripts/pit17/calibration_fail.txt \
  literal scripts/pit17/calibration_literal_fail.txt
if [ -f scripts/pit17/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit17/validation.tsv VerifiedJudgeKr/PIT/DividendValidation.lean \
  VerifiedJudgeKr.PIT.Dividend VJK.PIT.Dividend.Validation calibrated \
  "배당소득·의제배당 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit17/validation_fail.txt \
  literal scripts/pit17/validation_literal_fail.txt
fi
if [ -f scripts/pit17/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit17/holdout.tsv VerifiedJudgeKr/PIT/DividendHoldout.lean \
  VerifiedJudgeKr.PIT.Dividend VJK.PIT.Dividend.Holdout calibrated \
  "배당소득·의제배당 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit17/holdout_fail.txt \
  literal scripts/pit17/holdout_literal_fail.txt
fi
