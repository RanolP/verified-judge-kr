#!/bin/sh
# 손익 귀속시기 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit40/calibration.tsv VerifiedJudgeKr/CIT/TimingCalibration.lean \
  VerifiedJudgeKr.CIT.Timing VJK.CIT.Timing.Calibration calibrated \
  "손익 귀속시기 보정용 판례 (2000~2014년 선고)" scripts/cit40/calibration_fail.txt \
  literal scripts/cit40/calibration_literal_fail.txt
if [ -f scripts/cit40/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit40/validation.tsv VerifiedJudgeKr/CIT/TimingValidation.lean \
  VerifiedJudgeKr.CIT.Timing VJK.CIT.Timing.Validation calibrated \
  "손익 귀속시기 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit40/validation_fail.txt \
  literal scripts/cit40/validation_literal_fail.txt
fi
if [ -f scripts/cit40/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit40/holdout.tsv VerifiedJudgeKr/CIT/TimingHoldout.lean \
  VerifiedJudgeKr.CIT.Timing VJK.CIT.Timing.Holdout calibrated \
  "손익 귀속시기 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit40/holdout_fail.txt \
  literal scripts/cit40/holdout_literal_fail.txt
fi
