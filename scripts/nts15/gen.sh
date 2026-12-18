#!/bin/sh
# 국세 신의칙·비과세관행·소급과세 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts15/calibration.tsv VerifiedJudgeKr/NTS/GoodFaithCalibration.lean \
  VerifiedJudgeKr.NTS.GoodFaith VJK.NTS.GoodFaith.Calibration calibrated \
  "국세 신의칙·비과세관행·소급과세 보정용 판례 (2000~2014년 선고)" scripts/nts15/calibration_fail.txt \
  literal scripts/nts15/calibration_literal_fail.txt
if [ -f scripts/nts15/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts15/validation.tsv VerifiedJudgeKr/NTS/GoodFaithValidation.lean \
  VerifiedJudgeKr.NTS.GoodFaith VJK.NTS.GoodFaith.Validation calibrated \
  "국세 신의칙·비과세관행·소급과세 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts15/validation_fail.txt \
  literal scripts/nts15/validation_literal_fail.txt
fi
if [ -f scripts/nts15/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts15/holdout.tsv VerifiedJudgeKr/NTS/GoodFaithHoldout.lean \
  VerifiedJudgeKr.NTS.GoodFaith VJK.NTS.GoodFaith.Holdout calibrated \
  "국세 신의칙·비과세관행·소급과세 hold-out 판례 (1992~1999년 선고, 규칙 고정 후)" scripts/nts15/holdout_fail.txt \
  literal scripts/nts15/holdout_literal_fail.txt
fi
