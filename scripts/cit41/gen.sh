#!/bin/sh
# 법인의 자산 취득가액 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit41/calibration.tsv VerifiedJudgeKr/CIT/AssetCostCalibration.lean \
  VerifiedJudgeKr.CIT.AssetCost VJK.CIT.AssetCost.Calibration calibrated \
  "법인의 자산 취득가액 보정용 판례 (2000~2014년 선고)" scripts/cit41/calibration_fail.txt \
  literal scripts/cit41/calibration_literal_fail.txt
if [ -f scripts/cit41/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit41/validation.tsv VerifiedJudgeKr/CIT/AssetCostValidation.lean \
  VerifiedJudgeKr.CIT.AssetCost VJK.CIT.AssetCost.Validation calibrated \
  "법인의 자산 취득가액 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit41/validation_fail.txt \
  literal scripts/cit41/validation_literal_fail.txt
fi
if [ -f scripts/cit41/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit41/holdout.tsv VerifiedJudgeKr/CIT/AssetCostHoldout.lean \
  VerifiedJudgeKr.CIT.AssetCost VJK.CIT.AssetCost.Holdout calibrated \
  "법인의 자산 취득가액 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit41/holdout_fail.txt \
  literal scripts/cit41/holdout_literal_fail.txt
fi
