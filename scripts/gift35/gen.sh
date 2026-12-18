#!/bin/sh
# 저가양수·고가양도 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/gift35/calibration.tsv VerifiedJudgeKr/Gift/LowHighCalibration.lean \
  VerifiedJudgeKr.Gift.LowHigh VJK.Gift.LowHigh.Calibration calibrated \
  "저가양수·고가양도 증여 보정용 판례 (2000~2014년 선고)" scripts/gift35/calibration_fail.txt \
  literal scripts/gift35/calibration_literal_fail.txt
if [ -f scripts/gift35/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift35/validation.tsv VerifiedJudgeKr/Gift/LowHighValidation.lean \
  VerifiedJudgeKr.Gift.LowHigh VJK.Gift.LowHigh.Validation calibrated \
  "저가양수·고가양도 증여 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/gift35/validation_fail.txt \
  literal scripts/gift35/validation_literal_fail.txt
fi
if [ -f scripts/gift35/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift35/holdout.tsv VerifiedJudgeKr/Gift/LowHighHoldout.lean \
  VerifiedJudgeKr.Gift.LowHigh VJK.Gift.LowHigh.Holdout calibrated \
  "저가양수·고가양도 증여 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/gift35/holdout_fail.txt \
  literal scripts/gift35/holdout_literal_fail.txt
fi
