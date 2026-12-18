#!/bin/sh
# 제2차 납세의무 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts39/calibration.tsv VerifiedJudgeKr/NTS/SecondaryLiabilityCalibration.lean \
  VerifiedJudgeKr.NTS.SecondaryLiability VJK.NTS.SecondaryLiability.Calibration calibrated \
  "제2차 납세의무 보정용 판례 (2000~2014년 선고)" scripts/nts39/calibration_fail.txt \
  literal scripts/nts39/calibration_literal_fail.txt
if [ -f scripts/nts39/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts39/validation.tsv VerifiedJudgeKr/NTS/SecondaryLiabilityValidation.lean \
  VerifiedJudgeKr.NTS.SecondaryLiability VJK.NTS.SecondaryLiability.Validation calibrated \
  "제2차 납세의무 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts39/validation_fail.txt \
  literal scripts/nts39/validation_literal_fail.txt
fi
if [ -f scripts/nts39/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts39/holdout.tsv VerifiedJudgeKr/NTS/SecondaryLiabilityHoldout.lean \
  VerifiedJudgeKr.NTS.SecondaryLiability VJK.NTS.SecondaryLiability.Holdout calibrated \
  "제2차 납세의무 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts39/holdout_fail.txt \
  literal scripts/nts39/holdout_literal_fail.txt
fi
