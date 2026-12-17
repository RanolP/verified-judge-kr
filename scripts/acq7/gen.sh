#!/bin/sh
# 취득세 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/acq7/calibration.tsv VerifiedJudgeKr/LocalTax/AcquisitionCalibration.lean \
  VerifiedJudgeKr.LocalTax.Acquisition VJK.LocalTax.Acquisition.Calibration calibrated \
  "취득세 납세의무 보정용 판례 (2000~2014년 선고)" scripts/acq7/calibration_fail.txt \
  literal scripts/acq7/calibration_literal_fail.txt
if [ -f scripts/acq7/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/acq7/validation.tsv VerifiedJudgeKr/LocalTax/AcquisitionValidation.lean \
  VerifiedJudgeKr.LocalTax.Acquisition VJK.LocalTax.Acquisition.Validation calibrated \
  "취득세 납세의무 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/acq7/validation_fail.txt \
  literal scripts/acq7/validation_literal_fail.txt
fi
if [ -f scripts/acq7/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/acq7/holdout.tsv VerifiedJudgeKr/LocalTax/AcquisitionHoldout.lean \
  VerifiedJudgeKr.LocalTax.Acquisition VJK.LocalTax.Acquisition.Holdout calibrated \
  "취득세 납세의무 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/acq7/holdout_fail.txt \
  literal scripts/acq7/holdout_literal_fail.txt
fi
