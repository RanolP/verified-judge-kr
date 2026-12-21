#!/bin/sh
# 외국법인·비거주자 국내원천소득 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/cit93/calibration.tsv VerifiedJudgeKr/CIT/DomesticSourceCalibration.lean \
  VerifiedJudgeKr.CIT.DomesticSource VJK.CIT.DomesticSource.Calibration calibrated \
  "외국법인·비거주자 국내원천소득 보정용 판례 (2000~2014년 선고)" scripts/cit93/calibration_fail.txt \
  literal scripts/cit93/calibration_literal_fail.txt
if [ -f scripts/cit93/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit93/validation.tsv VerifiedJudgeKr/CIT/DomesticSourceValidation.lean \
  VerifiedJudgeKr.CIT.DomesticSource VJK.CIT.DomesticSource.Validation calibrated \
  "외국법인·비거주자 국내원천소득 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/cit93/validation_fail.txt \
  literal scripts/cit93/validation_literal_fail.txt
fi
if [ -f scripts/cit93/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/cit93/holdout.tsv VerifiedJudgeKr/CIT/DomesticSourceHoldout.lean \
  VerifiedJudgeKr.CIT.DomesticSource VJK.CIT.DomesticSource.Holdout calibrated \
  "외국법인·비거주자 국내원천소득 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/cit93/holdout_fail.txt \
  literal scripts/cit93/holdout_literal_fail.txt
fi
