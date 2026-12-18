#!/bin/sh
# 가산세 정당한 사유 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts48/calibration.tsv VerifiedJudgeKr/NTS/PenaltyCalibration.lean \
  VerifiedJudgeKr.NTS.Penalty VJK.NTS.Penalty.Calibration calibrated \
  "가산세 정당한 사유 보정용 판례 (2000~2014년 선고)" scripts/nts48/calibration_fail.txt \
  literal scripts/nts48/calibration_literal_fail.txt
if [ -f scripts/nts48/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts48/validation.tsv VerifiedJudgeKr/NTS/PenaltyValidation.lean \
  VerifiedJudgeKr.NTS.Penalty VJK.NTS.Penalty.Validation calibrated \
  "가산세 정당한 사유 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts48/validation_fail.txt \
  literal scripts/nts48/validation_literal_fail.txt
fi
if [ -f scripts/nts48/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts48/holdout.tsv VerifiedJudgeKr/NTS/PenaltyHoldout.lean \
  VerifiedJudgeKr.NTS.Penalty VJK.NTS.Penalty.Holdout calibrated \
  "가산세 정당한 사유 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts48/holdout_fail.txt \
  literal scripts/nts48/holdout_literal_fail.txt
fi
