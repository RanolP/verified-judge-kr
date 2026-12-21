#!/bin/sh
# 세무조사 절차·과세전적부심사 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts81/calibration.tsv VerifiedJudgeKr/NTS/AuditCalibration.lean \
  VerifiedJudgeKr.NTS.Audit VJK.NTS.Audit.Calibration calibrated \
  "세무조사 절차·과세전적부심사 보정용 판례 (2006~2014년 선고)" scripts/nts81/calibration_fail.txt \
  literal scripts/nts81/calibration_literal_fail.txt
if [ -f scripts/nts81/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts81/validation.tsv VerifiedJudgeKr/NTS/AuditValidation.lean \
  VerifiedJudgeKr.NTS.Audit VJK.NTS.Audit.Validation calibrated \
  "세무조사 절차·과세전적부심사 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts81/validation_fail.txt \
  literal scripts/nts81/validation_literal_fail.txt
fi
if [ -f scripts/nts81/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts81/holdout.tsv VerifiedJudgeKr/NTS/AuditHoldout.lean \
  VerifiedJudgeKr.NTS.Audit VJK.NTS.Audit.Holdout calibrated \
  "세무조사 절차·과세전적부심사 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts81/holdout_fail.txt \
  literal scripts/nts81/holdout_literal_fail.txt
fi
