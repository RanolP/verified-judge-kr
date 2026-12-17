#!/bin/sh
# 양도가액 산정 기준 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit96/calibration.tsv VerifiedJudgeKr/PIT/BasisCalibration.lean \
  VerifiedJudgeKr.PIT.Basis VJK.PIT.Basis.Calibration calibrated \
  "양도가액 산정 기준 보정용 판례 (2000~2014년 선고)" scripts/pit96/calibration_fail.txt \
  literal scripts/pit96/calibration_literal_fail.txt
if [ -f scripts/pit96/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit96/validation.tsv VerifiedJudgeKr/PIT/BasisValidation.lean \
  VerifiedJudgeKr.PIT.Basis VJK.PIT.Basis.Validation calibrated \
  "양도가액 산정 기준 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit96/validation_fail.txt \
  literal scripts/pit96/validation_literal_fail.txt
fi
if [ -f scripts/pit96/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit96/holdout.tsv VerifiedJudgeKr/PIT/BasisHoldout.lean \
  VerifiedJudgeKr.PIT.Basis VJK.PIT.Basis.Holdout calibrated \
  "양도가액 산정 기준 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit96/holdout_fail.txt \
  literal scripts/pit96/holdout_literal_fail.txt
fi
