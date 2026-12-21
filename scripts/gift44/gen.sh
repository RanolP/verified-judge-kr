#!/bin/sh
# 증여추정(상증세법 제44조·제45조) 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/gift44/calibration.tsv VerifiedJudgeKr/Gift/PresumptionCalibration.lean \
  VerifiedJudgeKr.Gift.Presumption VJK.Gift.Presumption.Calibration calibrated \
  "증여추정(제44조·제45조) 보정용 판례 (2000~2014년 선고)" scripts/gift44/calibration_fail.txt \
  literal scripts/gift44/calibration_literal_fail.txt
if [ -f scripts/gift44/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift44/validation.tsv VerifiedJudgeKr/Gift/PresumptionValidation.lean \
  VerifiedJudgeKr.Gift.Presumption VJK.Gift.Presumption.Validation calibrated \
  "증여추정(제44조·제45조) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/gift44/validation_fail.txt \
  literal scripts/gift44/validation_literal_fail.txt
fi
if [ -f scripts/gift44/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift44/holdout.tsv VerifiedJudgeKr/Gift/PresumptionHoldout.lean \
  VerifiedJudgeKr.Gift.Presumption VJK.Gift.Presumption.Holdout calibrated \
  "증여추정(제44조·제45조) hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/gift44/holdout_fail.txt \
  literal scripts/gift44/holdout_literal_fail.txt
fi
