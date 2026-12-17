#!/bin/sh
# 양도 해당 여부 판례 TSV → Lean. 저장소 루트에서 실행.
set -e
python3 scripts/gen_lean_cases.py scripts/pit88/calibration.tsv VerifiedJudgeKr/PIT/TransferCalibration.lean \
  VerifiedJudgeKr.PIT.Transfer VJK.PIT.Transfer.Calibration calibrated \
  "양도 해당 여부 보정용 판례 (2000~2014년 선고)" scripts/pit88/calibration_fail.txt \
  literal scripts/pit88/calibration_literal_fail.txt
for s in validation holdout; do
if [ -f scripts/pit88/$s.tsv ]; then
  N=$(echo $s | sed 's/^./\U&/')
  python3 scripts/gen_lean_cases.py scripts/pit88/$s.tsv VerifiedJudgeKr/PIT/Transfer$N.lean \
    VerifiedJudgeKr.PIT.Transfer VJK.PIT.Transfer.$N calibrated \
    "양도 해당 여부 $s 판례 (규칙 고정 후)" scripts/pit88/${s}_fail.txt \
    literal scripts/pit88/${s}_literal_fail.txt
fi
done
