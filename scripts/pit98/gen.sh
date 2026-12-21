#!/bin/sh
# 양도·취득의 시기 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit98/calibration.tsv VerifiedJudgeKr/PIT/TransferDateCalibration.lean \
  VerifiedJudgeKr.PIT.TransferDate VJK.PIT.TransferDate.Calibration calibrated \
  "양도·취득의 시기 보정용 판례 (2000~2014년 선고)" scripts/pit98/calibration_fail.txt \
  literal scripts/pit98/calibration_literal_fail.txt
if [ -f scripts/pit98/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit98/validation.tsv VerifiedJudgeKr/PIT/TransferDateValidation.lean \
  VerifiedJudgeKr.PIT.TransferDate VJK.PIT.TransferDate.Validation calibrated \
  "양도·취득의 시기 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/pit98/validation_fail.txt \
  literal scripts/pit98/validation_literal_fail.txt
fi
if [ -f scripts/pit98/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/pit98/holdout.tsv VerifiedJudgeKr/PIT/TransferDateHoldout.lean \
  VerifiedJudgeKr.PIT.TransferDate VJK.PIT.TransferDate.Holdout calibrated \
  "양도·취득의 시기 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/pit98/holdout_fail.txt \
  literal scripts/pit98/holdout_literal_fail.txt
fi
