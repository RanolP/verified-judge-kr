#!/bin/sh
# 명예훼손 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/defamation/calibration.tsv VerifiedJudgeKr/Crim/DefamationCalibration.lean \
  VerifiedJudgeKr.Crim.Defamation VJK.Crim.Defamation.Calibration calibrated \
  "명예훼손·모욕 보정용 판례 (2000~2014년 선고)" scripts/defamation/calibration_fail.txt \
  literal scripts/defamation/calibration_literal_fail.txt
if [ -f scripts/defamation/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/defamation/validation.tsv VerifiedJudgeKr/Crim/DefamationValidation.lean \
  VerifiedJudgeKr.Crim.Defamation VJK.Crim.Defamation.Validation calibrated \
  "명예훼손·모욕 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/defamation/validation_fail.txt \
  literal scripts/defamation/validation_literal_fail.txt
fi
