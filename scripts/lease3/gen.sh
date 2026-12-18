#!/bin/sh
# 주택임대차 대항력·우선변제 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/lease3/calibration.tsv VerifiedJudgeKr/Civil/LeaseCalibration.lean \
  VerifiedJudgeKr.Civil.Lease VJK.Civil.Lease.Calibration calibrated \
  "주택임대차 대항력·우선변제 보정용 판례 (2000~2014년 선고)" scripts/lease3/calibration_fail.txt \
  literal scripts/lease3/calibration_literal_fail.txt
if [ -f scripts/lease3/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/lease3/validation.tsv VerifiedJudgeKr/Civil/LeaseValidation.lean \
  VerifiedJudgeKr.Civil.Lease VJK.Civil.Lease.Validation calibrated \
  "주택임대차 대항력·우선변제 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/lease3/validation_fail.txt \
  literal scripts/lease3/validation_literal_fail.txt
fi
if [ -f scripts/lease3/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/lease3/holdout.tsv VerifiedJudgeKr/Civil/LeaseHoldout.lean \
  VerifiedJudgeKr.Civil.Lease VJK.Civil.Lease.Holdout calibrated \
  "주택임대차 대항력·우선변제 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/lease3/holdout_fail.txt \
  literal scripts/lease3/holdout_literal_fail.txt
fi
