#!/bin/sh
# 공익법인 출연재산 과세가액 불산입·사후관리 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/gift48/calibration.tsv VerifiedJudgeKr/Gift/PublicInterestCalibration.lean \
  VerifiedJudgeKr.Gift.PublicInterest VJK.Gift.PublicInterest.Calibration calibrated \
  "공익법인 출연재산 과세가액 불산입·사후관리 보정용 판례 (2000~2014년 선고)" scripts/gift48/calibration_fail.txt \
  literal scripts/gift48/calibration_literal_fail.txt
if [ -f scripts/gift48/validation.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift48/validation.tsv VerifiedJudgeKr/Gift/PublicInterestValidation.lean \
  VerifiedJudgeKr.Gift.PublicInterest VJK.Gift.PublicInterest.Validation calibrated \
  "공익법인 출연재산 과세가액 불산입·사후관리 검증용 판례 (2015년 이후 선고, 규칙 고정 후)" scripts/gift48/validation_fail.txt \
  literal scripts/gift48/validation_literal_fail.txt
fi
if [ -f scripts/gift48/holdout.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift48/holdout.tsv VerifiedJudgeKr/Gift/PublicInterestHoldout.lean \
  VerifiedJudgeKr.Gift.PublicInterest VJK.Gift.PublicInterest.Holdout calibrated \
  "공익법인 출연재산 과세가액 불산입·사후관리 hold-out 판례 (2000년 전 선고, 규칙 고정 후)" scripts/gift48/holdout_fail.txt \
  literal scripts/gift48/holdout_literal_fail.txt
fi
