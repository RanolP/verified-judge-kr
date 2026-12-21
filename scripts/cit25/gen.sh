#!/bin/sh
# 접대비·기부금 손금불산입 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit25/calibration.tsv VerifiedJudgeKr/CIT/DonationCalibration.lean \
  VerifiedJudgeKr.CIT.Donation VJK.CIT.Donation.Calibration calibrated \
  "접대비·기부금 손금불산입 보정용 판례 (2000~2014년 선고)" scripts/cit25/calibration_fail.txt \
  literal scripts/cit25/calibration_literal_fail.txt
if [ -f scripts/cit25/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit25/validation.tsv VerifiedJudgeKr/CIT/DonationValidation.lean \
  VerifiedJudgeKr.CIT.Donation VJK.CIT.Donation.Validation calibrated \
  "접대비·기부금 손금불산입 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit25/validation_fail.txt \
  literal scripts/cit25/validation_literal_fail.txt
fi
if [ -f scripts/cit25/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit25/holdout.tsv VerifiedJudgeKr/CIT/DonationHoldout.lean \
  VerifiedJudgeKr.CIT.Donation VJK.CIT.Donation.Holdout calibrated \
  "접대비·기부금 손금불산입 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit25/holdout_fail.txt \
  literal scripts/cit25/holdout_literal_fail.txt
fi
