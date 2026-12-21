#!/bin/sh
# 지급이자 손금불산입(업무무관 자산·가지급금) 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit28/calibration.tsv VerifiedJudgeKr/CIT/InterestCalibration.lean \
  VerifiedJudgeKr.CIT.Interest VJK.CIT.Interest.Calibration calibrated \
  "지급이자 손금불산입(업무무관 자산·가지급금) 보정용 판례 (2000~2014년 선고)" scripts/cit28/calibration_fail.txt \
  literal scripts/cit28/calibration_literal_fail.txt
if [ -f scripts/cit28/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit28/validation.tsv VerifiedJudgeKr/CIT/InterestValidation.lean \
  VerifiedJudgeKr.CIT.Interest VJK.CIT.Interest.Validation calibrated \
  "지급이자 손금불산입(업무무관 자산·가지급금) 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit28/validation_fail.txt \
  literal scripts/cit28/validation_literal_fail.txt
fi
if [ -f scripts/cit28/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit28/holdout.tsv VerifiedJudgeKr/CIT/InterestHoldout.lean \
  VerifiedJudgeKr.CIT.Interest VJK.CIT.Interest.Holdout calibrated \
  "지급이자 손금불산입(업무무관 자산·가지급금) hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit28/holdout_fail.txt \
  literal scripts/cit28/holdout_literal_fail.txt
fi
