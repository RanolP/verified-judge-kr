#!/bin/sh
# 금품 청산 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/wage36/calibration.tsv VerifiedJudgeKr/Labor/WageSettlementCalibration.lean \
  VerifiedJudgeKr.Labor.WageSettlement VJK.Labor.WageSettlement.Calibration calibrated \
  "금품 청산 보정용 판례 (2000~2014년 선고)" scripts/wage36/calibration_fail.txt \
  literal scripts/wage36/calibration_literal_fail.txt
if [ -f scripts/wage36/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/wage36/validation.tsv VerifiedJudgeKr/Labor/WageSettlementValidation.lean \
  VerifiedJudgeKr.Labor.WageSettlement VJK.Labor.WageSettlement.Validation calibrated \
  "금품 청산 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/wage36/validation_fail.txt \
  literal scripts/wage36/validation_literal_fail.txt
fi
if [ -f scripts/wage36/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/wage36/holdout.tsv VerifiedJudgeKr/Labor/WageSettlementHoldout.lean \
  VerifiedJudgeKr.Labor.WageSettlement VJK.Labor.WageSettlement.Holdout calibrated \
  "금품 청산 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/wage36/holdout_fail.txt \
  literal scripts/wage36/holdout_literal_fail.txt
fi
