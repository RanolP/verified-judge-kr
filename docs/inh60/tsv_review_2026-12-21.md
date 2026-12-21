# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 172: 문제 없음 56, 경미(결과 영향 없음, 관례 문제) 103, 정정 필요 13.
- 반영 10행, 보류 3행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/inh60/calibration.tsv` | 72/84 (72) | 74/84 (74) |
| `scripts/inh60/holdout.tsv` | 43/55 (43) | 48/55 (48) |
| `scripts/inh60/validation.tsv` | 25/33 (25) | 26/33 (26) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2000두10489-1 | supplementaryOk: none → supplementaryOk := some false | 법 제66조를 증여재산에까지 적용하는 것은 조세법규를 합리적 이유 없이 확장 또는 유추해석하는 것으로 허용될 수 없다 |
| calibration | 97누1679-1 | method: .appraisal → method := .supplementary | 같은 법 제9조 제4항 제1호, 같은법시행령 제5조의2 제3호가 정한 보충적 평가방법에 따라 근저당권을 설정하기 위하여 감정평가업자가 감정한 가액을 이 사건 부동산의 가액으로 평가 |
| calibration | 2013두13723-2 | marketExists: none → marketExists := some false | 상장주식은 특별한 사정이 없는 한 … 최종시세가액의 평균액만이 그 시가로 간주된다 … 양도가액 229,380,034원을 매매사례가액인 시가로 보아야 한다는 원고들의 주장을 배척 |
| holdout | 89누6457-1 | supplementaryOk: none → some false | 원인무효로 말소되어야 할 근저당권설정등기에 기한 채권최고액을 상속재산의 가액으로 삼을 수는 없다 |
| holdout | 90누1106-1 | supplementaryOk: none → some false | 상속이 개시된 1984.10.21. 이후인 1986.3.7.부터 7.16.까지 사이에 위 대지에 관하여 위 각 근저당권이 설정되었음이 명백하여 ... 채권최고액을 기준으로 한 것이 |
| holdout | 92누4840-1 | marketExists: none → marketExists := some true | 이것만으로 위 주택과 토지에 대한 시가를 산정할 수 없다는 점이 입증되었다고 보기 어렵고, 따라서 위 주택과 토지에 대하여 보충적 평가벙법을 사용하여 가액을 평가한 피고의 조치는  |
| holdout | 92누4840-3 | supplementaryOk: none → supplementaryOk := some false | 피고가 1988.11.경을 기준으로 상속재산가액을 평가한 것은 잘못된 것으로서 이 사건 과세처분은 이 사유만으로도 위법하다 |
| holdout | 94누3032-2 | marketExists: none → marketExists := some true | 위 상속재산의 시가를 산정하기 어려운 사정에 대하여는 아무런 주장입증을 하지 아니하였고 달리 시가를 산정하기 어려운 사정이 있다고 볼 만한 아무런 자료가 없음 |
| validation | 2025두32147-1 | marketExists: none → marketExists := some true | 2015. 1.경 매매된 비교 대상 토지의 거래가액을 기준으로 산정한 이 사건 토지의 가액은 객관성과 합리성을 갖추어 … 취득가액으로 봄이 타당하다고 판단 … 원심의 판단에 … 잘 |
| validation | 2015두53046-1 | date: 20160928 → date := 20120703 | 소외인은 청약철회기간이 경과한 2012. 7. 3. … 2012. 7. 19. … 각 증여 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 98두13942-1 | marketExists: some true → marketExists := some false | 독립 재판단 불일치 |
| validation | 2014두2331-3 | marketExists: some true → marketExists 삭제(none) | 독립 재판단 불일치 |
| validation | 2024두54348-4 | marketExists: some true → marketExists := some false; inPeriod: none → inPeriod := some false | 독립 재판단 불일치 |
