#!/bin/sh
# 1세대1주택 판례 theorem 파일 생성. 사용: sh scripts/pit_onehouse/gen.sh <집합> <모듈 이름> <제목>
# 실패 목록(<집합>_fail.txt, <집합>_literal_fail.txt)은 eval.py --write가 만든 기록이다.
set -e
S=scripts/pit_onehouse
python3 -X utf8 $S/eval.py $S/$1.tsv --write $S/$1_fail.txt $S/$1_literal_fail.txt
python3 -X utf8 scripts/gen_lean_cases.py $S/$1.tsv VerifiedJudgeKr/PIT/OneHouse/$2.lean \
  VerifiedJudgeKr.PIT.OneHouse.Statute VJK.PIT.OneHouse.$2 calibrated "$3" \
  $S/$1_fail.txt literal $S/$1_literal_fail.txt
