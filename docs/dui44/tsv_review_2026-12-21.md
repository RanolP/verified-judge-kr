# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 84: 문제 없음 30, 경미(결과 영향 없음, 관례 문제) 49, 정정 필요 5.
- 반영 4행, 보류 1행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/dui44/validation.tsv` | 15/21 (14) | 16/21 (15) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2009도2109-1 | onRoad: (없음) → onRoad := some true | 화물자동차를 운전하여 가다가 도로 우측 가드레일을 들이받고 차량이 논으로 빠지는 사고 |
| calibration | 2009도10871-1 | onRoad: (없음) → onRoad := some true | 승용차를 운전하여 가다가 도로 우측 갓길에 정차해 있던 중 같은 방향으로 진행하던 화물차에 추돌당하는 사고 |
| holdout | 90도720-2 | driving: none → driving := some true | 피고인이 자동차를 운전하거나 … 측정에 응하지 아니할 당시 |
| validation | 2025도16613-1 | bacProven: none → bacProven := some false | 이 사건 호흡조사 음주측정 결과는 … 중요한 증거로서 이를 대체할 다른 증거가 없기는 하나 … 유죄 인정의 증거로 사용할 수 없다 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| validation | 2017도661-1 | bacMilli: some 47 → none | 독립 재판단 불일치 |
