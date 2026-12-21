#!/bin/sh
# 조세소송의 대상 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/adm19/calibration.tsv VerifiedJudgeKr/Admin/TaxActionCalibration.lean \
  VerifiedJudgeKr.Admin.TaxAction VJK.Admin.TaxAction.Calibration calibrated \
  "조세소송의 대상 보정용 판례 (2000~2014년 선고)" scripts/adm19/calibration_fail.txt \
  literal scripts/adm19/calibration_literal_fail.txt
if [ -f scripts/adm19/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/adm19/validation.tsv VerifiedJudgeKr/Admin/TaxActionValidation.lean \
  VerifiedJudgeKr.Admin.TaxAction VJK.Admin.TaxAction.Validation calibrated \
  "조세소송의 대상 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/adm19/validation_fail.txt \
  literal scripts/adm19/validation_literal_fail.txt
fi
if [ -f scripts/adm19/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/adm19/holdout.tsv VerifiedJudgeKr/Admin/TaxActionHoldout.lean \
  VerifiedJudgeKr.Admin.TaxAction VJK.Admin.TaxAction.Holdout calibrated \
  "조세소송의 대상 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/adm19/holdout_fail.txt \
  literal scripts/adm19/holdout_literal_fail.txt
fi
