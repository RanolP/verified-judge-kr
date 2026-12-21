#!/bin/sh
# 상속세 과세가액 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/inh13/calibration.tsv VerifiedJudgeKr/Gift/EstateBaseCalibration.lean \
  VerifiedJudgeKr.Gift.EstateBase VJK.Gift.EstateBase.Calibration calibrated \
  "상속세 과세가액 보정용 판례 (2000~2014년 선고)" scripts/inh13/calibration_fail.txt \
  literal scripts/inh13/calibration_literal_fail.txt
if [ -f scripts/inh13/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/inh13/validation.tsv VerifiedJudgeKr/Gift/EstateBaseValidation.lean \
  VerifiedJudgeKr.Gift.EstateBase VJK.Gift.EstateBase.Validation calibrated \
  "상속세 과세가액 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/inh13/validation_fail.txt \
  literal scripts/inh13/validation_literal_fail.txt
fi
if [ -f scripts/inh13/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/inh13/holdout.tsv VerifiedJudgeKr/Gift/EstateBaseHoldout.lean \
  VerifiedJudgeKr.Gift.EstateBase VJK.Gift.EstateBase.Holdout calibrated \
  "상속세 과세가액 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/inh13/holdout_fail.txt \
  literal scripts/inh13/holdout_literal_fail.txt
fi
