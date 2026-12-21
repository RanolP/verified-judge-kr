# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 33: 문제 없음 9, 경미(결과 영향 없음, 관례 문제) 19, 정정 필요 5.
- 반영 5행, 보류 0행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/prop107/calibration.tsv` | 10/11 (8) | 10/11 (7) |
| `scripts/prop107/holdout.tsv` | 11/13 (11) | 12/13 (12) |
| `scripts/prop107/validation.tsv` | 7/9 (7) | 9/9 (9) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2012두26852-1 | date: 20141127 → date := 20050601 | 피고는 … 2010. 5. 3. 원고에게 2005년도 종합부동산세 등 … 부과하는 이 사건 처분 |
| calibration | 2004두8767-2 | registeredOwner: some false → registeredOwner := some true | 나머지 구분점포에 관하여는 건축물관리대장상 파산자 회사의 소유로 등재되어 있을 뿐 미등기 상태 |
| holdout | 98두13140-1 | actualOwner: none → actualOwner := some false | 원고를 쟁점 토지에 대한 사실상 소유자로 인정하여 … 한 것이 아니라 쟁점 토지에 대한 소유자를 원고로 오인함으로써 |
| validation | 2016두50846-1 | trust: trust := some false → trust := some true | 하나다올신탁은 … 각 소유권이전등기와 신탁등기를 마쳤다 / 원심은 과세기준일인 2013. 6. 1. 현재 … 제107조 제2항 제5호 본문에 따라 실질적 위탁자인 원고라고 판단 |
| validation | 2017두32142-1 | trust: trust := some false → trust := some true | 이 사건 각 토지는 하나다올신탁을 수탁자로 한 신탁등기가 마쳐져 있어 구 지방세법 제107조 제2항 제5호 본문에 따라 위탁자가 납세의무를 부담하는 경우에 해당 |
