#!/bin/sh
# 납세고지의 방식과 하자 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/ntc9/calibration.tsv VerifiedJudgeKr/NTS/NoticeCalibration.lean \
  VerifiedJudgeKr.NTS.Notice VJK.NTS.Notice.Calibration calibrated \
  "납세고지의 방식과 하자 보정용 판례 (2000~2014년 선고)" scripts/ntc9/calibration_fail.txt \
  literal scripts/ntc9/calibration_literal_fail.txt
if [ -f scripts/ntc9/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/ntc9/validation.tsv VerifiedJudgeKr/NTS/NoticeValidation.lean \
  VerifiedJudgeKr.NTS.Notice VJK.NTS.Notice.Validation calibrated \
  "납세고지의 방식과 하자 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/ntc9/validation_fail.txt \
  literal scripts/ntc9/validation_literal_fail.txt
fi
if [ -f scripts/ntc9/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/ntc9/holdout.tsv VerifiedJudgeKr/NTS/NoticeHoldout.lean \
  VerifiedJudgeKr.NTS.Notice VJK.NTS.Notice.Holdout calibrated \
  "납세고지의 방식과 하자 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/ntc9/holdout_fail.txt \
  literal scripts/ntc9/holdout_literal_fail.txt
fi
