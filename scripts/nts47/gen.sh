#!/bin/sh
# 가산세 종류·요건 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts47/calibration.tsv VerifiedJudgeKr/NTS/PenaltyKindCalibration.lean \
  VerifiedJudgeKr.NTS.PenaltyKind VJK.NTS.PenaltyKind.Calibration calibrated \
  "가산세 종류·요건 보정용 판례 (2000~2014년 선고)" scripts/nts47/calibration_fail.txt \
  literal scripts/nts47/calibration_literal_fail.txt
if [ -f scripts/nts47/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts47/validation.tsv VerifiedJudgeKr/NTS/PenaltyKindValidation.lean \
  VerifiedJudgeKr.NTS.PenaltyKind VJK.NTS.PenaltyKind.Validation calibrated \
  "가산세 종류·요건 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts47/validation_fail.txt \
  literal scripts/nts47/validation_literal_fail.txt
fi
if [ -f scripts/nts47/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts47/holdout.tsv VerifiedJudgeKr/NTS/PenaltyKindHoldout.lean \
  VerifiedJudgeKr.NTS.PenaltyKind VJK.NTS.PenaltyKind.Holdout calibrated \
  "가산세 종류·요건 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts47/holdout_fail.txt \
  literal scripts/nts47/holdout_literal_fail.txt
fi
