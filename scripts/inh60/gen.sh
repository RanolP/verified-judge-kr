#!/bin/sh
# 재산평가 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/inh60/calibration.tsv VerifiedJudgeKr/Gift/ValuationCalibration.lean \
  VerifiedJudgeKr.Gift.Valuation VJK.Gift.Valuation.Calibration calibrated \
  "재산평가 보정용 판례 (2000~2014년 선고)" scripts/inh60/calibration_fail.txt \
  literal scripts/inh60/calibration_literal_fail.txt
if [ -f scripts/inh60/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/inh60/validation.tsv VerifiedJudgeKr/Gift/ValuationValidation.lean \
  VerifiedJudgeKr.Gift.Valuation VJK.Gift.Valuation.Validation calibrated \
  "재산평가 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/inh60/validation_fail.txt \
  literal scripts/inh60/validation_literal_fail.txt
fi
if [ -f scripts/inh60/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/inh60/holdout.tsv VerifiedJudgeKr/Gift/ValuationHoldout.lean \
  VerifiedJudgeKr.Gift.Valuation VJK.Gift.Valuation.Holdout calibrated \
  "재산평가 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/inh60/holdout_fail.txt \
  literal scripts/inh60/holdout_literal_fail.txt
fi
