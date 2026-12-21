# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 138: 문제 없음 100, 경미(결과 영향 없음, 관례 문제) 28, 정정 필요 10.
- 반영 7행, 보류 3행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/gift45/holdout.tsv` | 35/58 (35) | 38/58 (38) |
| `scripts/gift45/validation.tsv` | 39/45 (32) | 42/45 (32) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| holdout | 87누193-1 | returnedInTime: (기본값 false) → returnedInTime := true | 1984.10.29 위 김옥란 명의로 소유권보존등기를 하였다가 같은 해 11.1 다시 원고명의로 소유권이전등기를 경료한 사실 |
| holdout | 87누1052-2 | registered: (기본값 some true) → registered := some false | 그 매수명의자 앞으로 소유권이전등기를 경료하지 아니한 이상 위의 증여의제 규정은 적용될 여지가 없다 |
| holdout | 88누3925-1 | avoidance: (없음 = none) → avoidance := some false | 가장행위에 의한 증여회피의 가능성이 없을 뿐만 아니라 외부적으로 소유권을 취득한 명의자로서의 담세의 필요 내지 가치를 인정할 여지도 없으므로 … 증여의제규정은 적용되지 않는다 |
| holdout | 85누677-1 | expect: deemed → undetermined; ownerDiffers: (기본값 some true) → ownerDiffers := none | 명의신탁한 것이라고 볼 여지가 있고, 만약 명의신탁이 인정된다면 … 증여한 것으로 간주해야 할 것이다 … 명의신탁이 인정되는지 여부 … 심리판단하지 아니한 것은 |
| validation | 2012두13207-2 | sameTrustRelation: true → sameTrustRelation := false (필드 삭제) | 원고 1 명의로 명의개서를 마친 것에 대하여 증여의제로 과세하는 것은 적법 … 2011두10232 판결은 … 동일인 명의로 … 이 사건과 사안이 다르다 |
| validation | 2016두50792-5 | sameTrustRelation: true → (삭제: false); avoidance: none → avoidance := some true | 소외 1이 2003년경 원고에게 명의신탁하였음을 이유로 한 2003년 증여분 증여세 부과처분은 이중과세에 해당하지 않는다 |
| validation | 2014두2331-4 | sameTrustRelation: true → (삭제: false) | 원고 1 명의의 3, 4차 주식은 1차 주식을 매도하기 전에 다른 증권계좌를 통해 매수한 별개의 새로운 명의신탁 주식이므로 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| holdout | 90누530-1 | expect: deemed → undetermined | 독립 재판단 불일치 |
| validation | 2014두2331-7 | sameTrustRelation: true → (삭제: false) | 독립 재판단 불일치 |
| validation | 2018두37755-1 | sameTrustRelation: true → (삭제: false) | 독립 재판단 불일치 |
