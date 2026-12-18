#!/bin/sh
# 실질과세 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts14/calibration.tsv VerifiedJudgeKr/NTS/SubstanceCalibration.lean \
  VerifiedJudgeKr.NTS.Substance VJK.NTS.Substance.Calibration calibrated \
  "실질과세 보정용 판례 (2000~2014년 선고)" scripts/nts14/calibration_fail.txt \
  literal scripts/nts14/calibration_literal_fail.txt
if [ -f scripts/nts14/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts14/validation.tsv VerifiedJudgeKr/NTS/SubstanceValidation.lean \
  VerifiedJudgeKr.NTS.Substance VJK.NTS.Substance.Validation calibrated \
  "실질과세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts14/validation_fail.txt \
  literal scripts/nts14/validation_literal_fail.txt
fi
if [ -f scripts/nts14/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts14/holdout.tsv VerifiedJudgeKr/NTS/SubstanceHoldout.lean \
  VerifiedJudgeKr.NTS.Substance VJK.NTS.Substance.Holdout calibrated \
  "실질과세 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts14/holdout_fail.txt \
  literal scripts/nts14/holdout_literal_fail.txt
fi
