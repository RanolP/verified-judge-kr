#!/bin/sh
# 취득세 과세표준 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/acq10/calibration.tsv VerifiedJudgeKr/LocalTax/AcqBaseCalibration.lean \
  VerifiedJudgeKr.LocalTax.AcqBase VJK.LocalTax.AcqBase.Calibration calibrated \
  "취득세 과세표준 보정용 판례 (2000~2014년 선고)" scripts/acq10/calibration_fail.txt \
  literal scripts/acq10/calibration_literal_fail.txt
if [ -f scripts/acq10/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/acq10/validation.tsv VerifiedJudgeKr/LocalTax/AcqBaseValidation.lean \
  VerifiedJudgeKr.LocalTax.AcqBase VJK.LocalTax.AcqBase.Validation calibrated \
  "취득세 과세표준 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/acq10/validation_fail.txt \
  literal scripts/acq10/validation_literal_fail.txt
fi
if [ -f scripts/acq10/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/acq10/holdout.tsv VerifiedJudgeKr/LocalTax/AcqBaseHoldout.lean \
  VerifiedJudgeKr.LocalTax.AcqBase VJK.LocalTax.AcqBase.Holdout calibrated \
  "취득세 과세표준 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/acq10/holdout_fail.txt \
  literal scripts/acq10/holdout_literal_fail.txt
fi
