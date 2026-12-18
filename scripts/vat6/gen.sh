#!/bin/sh
# 재화의 공급 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/vat6/calibration.tsv VerifiedJudgeKr/VAT/SupplyCalibration.lean \
  VerifiedJudgeKr.VAT.Supply VJK.VAT.Supply.Calibration calibrated \
  "재화의 공급 보정용 판례 (2000~2014년 선고)" scripts/vat6/calibration_fail.txt \
  literal scripts/vat6/calibration_literal_fail.txt
if [ -f scripts/vat6/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat6/validation.tsv VerifiedJudgeKr/VAT/SupplyValidation.lean \
  VerifiedJudgeKr.VAT.Supply VJK.VAT.Supply.Validation calibrated \
  "재화의 공급 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/vat6/validation_fail.txt \
  literal scripts/vat6/validation_literal_fail.txt
fi
if [ -f scripts/vat6/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat6/holdout.tsv VerifiedJudgeKr/VAT/SupplyHoldout.lean \
  VerifiedJudgeKr.VAT.Supply VJK.VAT.Supply.Holdout calibrated \
  "재화의 공급 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/vat6/holdout_fail.txt \
  literal scripts/vat6/holdout_literal_fail.txt
fi
