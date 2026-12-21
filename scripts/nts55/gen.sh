#!/bin/sh
# 조세 불복 전심절차·청구기간·제소기간 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/nts55/calibration.tsv VerifiedJudgeKr/NTS/AppealCalibration.lean \
  VerifiedJudgeKr.NTS.Appeal VJK.NTS.Appeal.Calibration calibrated \
  "조세 불복 전심절차·청구기간·제소기간 보정용 판례 (2000~2014년 선고)" scripts/nts55/calibration_fail.txt \
  literal scripts/nts55/calibration_literal_fail.txt
if [ -f scripts/nts55/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts55/validation.tsv VerifiedJudgeKr/NTS/AppealValidation.lean \
  VerifiedJudgeKr.NTS.Appeal VJK.NTS.Appeal.Validation calibrated \
  "조세 불복 전심절차·청구기간·제소기간 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/nts55/validation_fail.txt \
  literal scripts/nts55/validation_literal_fail.txt
fi
if [ -f scripts/nts55/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/nts55/holdout.tsv VerifiedJudgeKr/NTS/AppealHoldout.lean \
  VerifiedJudgeKr.NTS.Appeal VJK.NTS.Appeal.Holdout calibrated \
  "조세 불복 전심절차·청구기간·제소기간 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/nts55/holdout_fail.txt \
  literal scripts/nts55/holdout_literal_fail.txt
fi
