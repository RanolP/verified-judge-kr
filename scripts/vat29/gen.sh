#!/bin/sh
# 부가가치세 과세표준(공급가액) 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/vat29/calibration.tsv VerifiedJudgeKr/VAT/TaxBaseCalibration.lean \
  VerifiedJudgeKr.VAT.TaxBase VJK.VAT.TaxBase.Calibration calibrated \
  "부가가치세 과세표준(공급가액) 보정용 판례 (2000~2014년 선고)" scripts/vat29/calibration_fail.txt \
  literal scripts/vat29/calibration_literal_fail.txt
if [ -f scripts/vat29/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat29/validation.tsv VerifiedJudgeKr/VAT/TaxBaseValidation.lean \
  VerifiedJudgeKr.VAT.TaxBase VJK.VAT.TaxBase.Validation calibrated \
  "부가가치세 과세표준(공급가액) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/vat29/validation_fail.txt \
  literal scripts/vat29/validation_literal_fail.txt
fi
if [ -f scripts/vat29/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/vat29/holdout.tsv VerifiedJudgeKr/VAT/TaxBaseHoldout.lean \
  VerifiedJudgeKr.VAT.TaxBase VJK.VAT.TaxBase.Holdout calibrated \
  "부가가치세 과세표준(공급가액) hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/vat29/holdout_fail.txt \
  literal scripts/vat29/holdout_literal_fail.txt
fi
