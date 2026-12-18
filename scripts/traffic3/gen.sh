#!/bin/sh
# 교통사고처리 특례 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/traffic3/calibration.tsv VerifiedJudgeKr/Crim/TrafficAccidentCalibration.lean \
  VerifiedJudgeKr.Crim.TrafficAccident VJK.Crim.TrafficAccident.Calibration calibrated \
  "교통사고처리 특례 보정용 판례 (2000~2014년 선고)" scripts/traffic3/calibration_fail.txt \
  literal scripts/traffic3/calibration_literal_fail.txt
if [ -f scripts/traffic3/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/traffic3/validation.tsv VerifiedJudgeKr/Crim/TrafficAccidentValidation.lean \
  VerifiedJudgeKr.Crim.TrafficAccident VJK.Crim.TrafficAccident.Validation calibrated \
  "교통사고처리 특례 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/traffic3/validation_fail.txt \
  literal scripts/traffic3/validation_literal_fail.txt
fi
if [ -f scripts/traffic3/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/traffic3/holdout.tsv VerifiedJudgeKr/Crim/TrafficAccidentHoldout.lean \
  VerifiedJudgeKr.Crim.TrafficAccident VJK.Crim.TrafficAccident.Holdout calibrated \
  "교통사고처리 특례 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/traffic3/holdout_fail.txt \
  literal scripts/traffic3/holdout_literal_fail.txt
fi
