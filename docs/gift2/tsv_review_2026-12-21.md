# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 65: 문제 없음 20, 경미(결과 영향 없음, 관례 문제) 36, 정정 필요 9.
- 반영 7행, 보류 2행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/gift2/calibration.tsv` | 12/13 (11) | 12/13 (12) |
| `scripts/gift2/holdout.tsv` | 9/10 (8) | 10/10 (10) |
| `scripts/gift2/validation.tsv` | 31/42 (31) | 34/42 (34) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2010두27189-1 | specificMet: none → specificMet := some false | 소외 2가 그 지분을 소외 2 자신의 명의로 이전한 행위는 … 이해상반되는 행위라고 할 것이어서, 특별대리인에 의하여 행하지 아니한 이상 무효 |
| calibration | 2000두4408-2 | date: date := 20020531 → date := 19930901 | 1993. 9.경 위 차용금의 변제에 갈음하여 원고에게 이 사건 토지에 대한 소유권이전등기를 경료하여 줌으로써 대물변제 |
| holdout | 96누5032-1 | civilGift: none → civilGift := some false | 위 소외인이 이 사건 연립주택 중 원고들 명의로 보존등기가 된 부분을 원고들에게 증여한 것이라 할 수 없다고 한 원심의 판단은 옳고 |
| holdout | 96누4725-1 | specificMet: none → specificMet := some false | 이 사건 과세처분의 근거조항인 법 제29조의2 제1항 제1호는 헌법재판소의 위와 같은 위헌결정으로 인하여 그 효력을 상실 |
| validation | 2013두13266-1 | excluded: none → excluded := some true | 결국 법 제2조 제3항, 제42조 제1항 제3호를 적용하여 원고에게 증여세를 부과한 이 사건 처분은 증여세 과세의 한계를 벗어난 것으로서 위법하다 |
| validation | 2014두37924-1 | excluded: none → excluded := some true | 원고가 특수관계에 있지 아니한 자로부터 금전을 무상으로 대여받은 경우에 해당하므로 그로 인하여 원고가 얻은 이익에 대하여는 법 제2조 제3항 등에 의하여 증여세를 부과할 수 없고 |
| validation | 2014두40722-1 | excluded: none → excluded := some true | 원고들이 특수관계에 있지 아니한 자로부터 금전을 무상으로 대여받은 경우에 해당하므로 그로 인하여 원고들이 얻은 이익에 대하여는 법 제2조 제3항 등에 의하여 증여세를 부과할 수 없 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| validation | 2017두55268-1 | gratuitous: none → gratuitous := some false; excluded: none → excluded := some true | 독립 재판단 불일치 |
| validation | 2017두57899-1 | gratuitous: none → gratuitous := some false; excluded: none → excluded := some true | 독립 재판단 불일치 |
