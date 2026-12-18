#!/bin/sh
# 양도소득 과세대상 자산 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit94/calibration.tsv VerifiedJudgeKr/PIT/CapitalAssetCalibration.lean \
  VerifiedJudgeKr.PIT.CapitalAsset VJK.PIT.CapitalAsset.Calibration calibrated \
  "양도소득 과세대상 자산 보정용 판례 (2000~2014년 선고)" scripts/pit94/calibration_fail.txt \
  literal scripts/pit94/calibration_literal_fail.txt
if [ -f scripts/pit94/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit94/validation.tsv VerifiedJudgeKr/PIT/CapitalAssetValidation.lean \
  VerifiedJudgeKr.PIT.CapitalAsset VJK.PIT.CapitalAsset.Validation calibrated \
  "양도소득 과세대상 자산 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit94/validation_fail.txt \
  literal scripts/pit94/validation_literal_fail.txt
fi
if [ -f scripts/pit94/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit94/holdout.tsv VerifiedJudgeKr/PIT/CapitalAssetHoldout.lean \
  VerifiedJudgeKr.PIT.CapitalAsset VJK.PIT.CapitalAsset.Holdout calibrated \
  "양도소득 과세대상 자산 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit94/holdout_fail.txt \
  literal scripts/pit94/holdout_literal_fail.txt
fi
