#!/bin/sh
# 소득처분 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit67/calibration.tsv VerifiedJudgeKr/CIT/DispositionCalibration.lean \
  VerifiedJudgeKr.CIT.Disposition VJK.CIT.Disposition.Calibration calibrated \
  "소득처분 보정용 판례 (2000~2014년 선고)" scripts/cit67/calibration_fail.txt \
  literal scripts/cit67/calibration_literal_fail.txt
if [ -f scripts/cit67/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit67/validation.tsv VerifiedJudgeKr/CIT/DispositionValidation.lean \
  VerifiedJudgeKr.CIT.Disposition VJK.CIT.Disposition.Validation calibrated \
  "소득처분 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit67/validation_fail.txt \
  literal scripts/cit67/validation_literal_fail.txt
fi
if [ -f scripts/cit67/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit67/holdout.tsv VerifiedJudgeKr/CIT/DispositionHoldout.lean \
  VerifiedJudgeKr.CIT.Disposition VJK.CIT.Disposition.Holdout calibrated \
  "소득처분 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit67/holdout_fail.txt \
  literal scripts/cit67/holdout_literal_fail.txt
fi
