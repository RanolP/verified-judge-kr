#!/bin/sh
# 명의신탁 증여의제 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/gift45/calibration.tsv VerifiedJudgeKr/Gift/NomineeTrustCalibration.lean \
  VerifiedJudgeKr.Gift.NomineeTrust VJK.Gift.NomineeTrust.Calibration calibrated \
  "명의신탁 증여의제 보정용 판례 (2000~2014년 선고)" scripts/gift45/calibration_fail.txt \
  literal scripts/gift45/calibration_literal_fail.txt
for set in validation holdout; do
if [ -f scripts/gift45/$set.tsv ]; then
python3 scripts/gen_lean_cases.py scripts/gift45/$set.tsv VerifiedJudgeKr/Gift/NomineeTrust$(echo $set | sed 's/^v/V/;s/^h/H/').lean \
  VerifiedJudgeKr.Gift.NomineeTrust VJK.Gift.NomineeTrust.$(echo $set | sed 's/^v/V/;s/^h/H/') calibrated \
  "명의신탁 증여의제 $set 판례 (규칙 고정 후)" scripts/gift45/${set}_fail.txt \
  literal scripts/gift45/${set}_literal_fail.txt
fi
done
