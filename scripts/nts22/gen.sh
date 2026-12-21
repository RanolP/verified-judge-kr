#!/bin/sh
# 납세의무의 성립·확정과 경정의 효력 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts22/calibration.tsv VerifiedJudgeKr/NTS/CorrectionCalibration.lean \
  VerifiedJudgeKr.NTS.Correction VJK.NTS.Correction.Calibration calibrated \
  "납세의무의 성립·확정과 경정의 효력 보정용 판례 (2000~2014년 선고)" scripts/nts22/calibration_fail.txt \
  literal scripts/nts22/calibration_literal_fail.txt
if [ -f scripts/nts22/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts22/validation.tsv VerifiedJudgeKr/NTS/CorrectionValidation.lean \
  VerifiedJudgeKr.NTS.Correction VJK.NTS.Correction.Validation calibrated \
  "납세의무의 성립·확정과 경정의 효력 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts22/validation_fail.txt \
  literal scripts/nts22/validation_literal_fail.txt
fi
if [ -f scripts/nts22/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts22/holdout.tsv VerifiedJudgeKr/NTS/CorrectionHoldout.lean \
  VerifiedJudgeKr.NTS.Correction VJK.NTS.Correction.Holdout calibrated \
  "납세의무의 성립·확정과 경정의 효력 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts22/holdout_fail.txt \
  literal scripts/nts22/holdout_literal_fail.txt
fi
