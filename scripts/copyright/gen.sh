#!/bin/sh
# 저작권 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/copyright/calibration.tsv VerifiedJudgeKr/Copyright/Calibration.lean \
  VerifiedJudgeKr.Copyright.Infringement VJK.Copyright.Calibration calibrated \
  "저작권 침해 보정용 판례 (2000~2014년 선고)" scripts/copyright/calibration_fail.txt \
  literal scripts/copyright/calibration_literal_fail.txt
if [ -f scripts/copyright/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/copyright/validation.tsv VerifiedJudgeKr/Copyright/Validation.lean \
  VerifiedJudgeKr.Copyright.Infringement VJK.Copyright.Validation calibrated \
  "저작권 침해 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/copyright/validation_fail.txt \
  literal scripts/copyright/validation_literal_fail.txt
fi
