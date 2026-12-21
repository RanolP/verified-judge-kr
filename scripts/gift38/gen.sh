#!/bin/sh
# 자본거래 등에 따른 이익의 증여 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/gift38/calibration.tsv VerifiedJudgeKr/Gift/CapitalDealCalibration.lean \
  VerifiedJudgeKr.Gift.CapitalDeal VJK.Gift.CapitalDeal.Calibration calibrated \
  "자본거래 등에 따른 이익의 증여 보정용 판례 (2000~2014년 선고)" scripts/gift38/calibration_fail.txt \
  literal scripts/gift38/calibration_literal_fail.txt
if [ -f scripts/gift38/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift38/validation.tsv VerifiedJudgeKr/Gift/CapitalDealValidation.lean \
  VerifiedJudgeKr.Gift.CapitalDeal VJK.Gift.CapitalDeal.Validation calibrated \
  "자본거래 등에 따른 이익의 증여 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/gift38/validation_fail.txt \
  literal scripts/gift38/validation_literal_fail.txt
fi
if [ -f scripts/gift38/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift38/holdout.tsv VerifiedJudgeKr/Gift/CapitalDealHoldout.lean \
  VerifiedJudgeKr.Gift.CapitalDeal VJK.Gift.CapitalDeal.Holdout calibrated \
  "자본거래 등에 따른 이익의 증여 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/gift38/holdout_fail.txt \
  literal scripts/gift38/holdout_literal_fail.txt
fi
