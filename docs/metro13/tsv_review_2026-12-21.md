# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 110: 문제 없음 35, 경미(결과 영향 없음, 관례 문제) 65, 정정 필요 10.
- 반영 8행, 보류 2행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/metro13/calibration.tsv` | 33/35 (28) | 32/35 (28) |
| `scripts/metro13/holdout.tsv` | 68/72 (55) | 63/72 (55) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2008두15091-1 | related: none → related := some false | 이 사건 건물의 전매차익을 남겨 그 손해를 만회할 목적으로 … 임의경매절차에서 … 낙찰받아 2005. 6. 30. 원고 명의로 소유권이전등기 |
| holdout | 84누66-1 | related: related := some true → related := some false | 그 목적사업인 상가 및 사무실을 신축하여 분양할 목적으로 1982.8.31 원판시 이건 토지들을 매수 |
| holdout | 85누636-1 | date: date := 19851126 → date := 19821218; within5y: none → within5y := some false | 1982.12.18 이 사건 영등포구 영등포동 8가 86의 2의 대지와 지상건물을 매수하여 지점이전절차를 밟고, 그 이전등기를 마친 |
| holdout | 87누191-1 | related: some true → related := some false | 불량채권의 회수를 위한 방편으로 일시 경락취득한 부동산에 대하여 … 설립이후 5년 이내에 취득한 부동산의 등기인 이상 이는 등록세중과세대상 |
| holdout | 87누772-1 | related: some true → related := some false | 비록 그 등기가 원고의 업무인 여신행위와 관련하여 발생한 불량채권의 회수를 위한 방편으로 일시 행하여진 것이었다 하여 등록세의 중과세대상에서 제외될 수 없는 |
| holdout | 91누5815-1 | within5y: none → within5y := some true | 1988. 6.27. 위 건물소재지에 상계지점을 설치 … 6. 28. 지점설치등기 … 그 해 8. 4.소유권이전등기 |
| holdout | 97누7899-1 | date: 19971111(선고일 대체) → date := 19920319; related: some true → related := some false | 1992. 3. 19. 공동주택(아파트)을 신축·분양하기 위하여 부산 소재 이 사건 토지 8,457.5㎡를 매수하여 소유권이전등기를 경료 |
| holdout | 97누7899-2 | related: some true → related := some false | 공동주택(아파트)을 신축·분양하기 위하여 … 1993. 12. 28. … 소유권보존등기 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| holdout | 84누238-1 | kind: metro_heavy (TSV 행 포함) → kind 'other' (행 제외) | 행 제외·유형 변경 제안이라 보류 |
| holdout | 85누1-1 | kind: metro_heavy (TSV 행 포함) → kind 'other' (행 제외) | 행 제외·유형 변경 제안이라 보류 |
