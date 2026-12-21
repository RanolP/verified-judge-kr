# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 117: 문제 없음 49, 경미(결과 영향 없음, 관례 문제) 60, 정정 필요 8.
- 반영 6행, 보류 2행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/acq7/calibration.tsv` | 37/39 (23) | 38/39 (23) |
| `scripts/acq7/validation.tsv` | 25/34 (14) | 25/34 (15) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2003두4331-1 | registered: none → registered := some true | 이혼에 따른 재산분할을 원인으로 한 부동산이전등기는 … 등록세 비과세대상에 포함되지 아니하고 |
| calibration | 2003두13342-1 | expect: liable → notLiable | 이 사건 처분일인 2002. 8. 2.에는 이미 제척기간이 만료되었다고 판단한 것은 정당하고 |
| validation | 2018두38345-1 | date: date := 20170327 → date := 20130225 | 원고가 2012. 12. 28. 소외인으로부터 매수한 … 잔금을 모두 지급하지는 않은 채 2013. 2. 25. 소유권이전등기를 마치고 |
| validation | 2018두49376-1 | ratioBefore: some 8100 → ratioBefore := some 9697 | 위 주식에 관하여 원고 명의로 명의개서를 마친 2015. 12. 30. 전후로 원고의 주식 소유비율은 동일하여 |
| validation | 2025두33508-1 | registered: registered := some false → registered := some true | 2020. 9. 3. ... 이 사건 부동산에 관하여 현물출자를 원인으로 한 소유권이전등기를 마쳤다 |
| validation | 2025두34929-1 | registered: (없음) → registered := some false; paid: (없음) → paid := some true | 수탁자를 소외 2로 하고, 해당 각각 신탁계약을 원인으로 한 소유권일부이전등기 및 신탁등기가 각각 마쳐졌다 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| holdout | 85누10-1 | role: some .seller → some .buyer; paid: some false → some true | 독립 재판단 불일치 |
| validation | 2019두53075-1 | titleDeferred: some true → titleDeferred := some false | 독립 재판단 불일치 |
