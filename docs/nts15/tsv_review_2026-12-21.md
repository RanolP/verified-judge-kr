# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 120: 문제 없음 81, 경미(결과 영향 없음, 관례 문제) 37, 정정 필요 2.
- 반영 1행, 보류 1행.

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| holdout | 93누517-1 | liabilityBefore: none → doctrine := .retroactivity, liabilityBefore := some true, re | 1985.9.4. 그 형인 소외 4 앞으로 소유권이전등기하였다가 같은 해 9.25. 이를 위 소외 1에게 전부 양도 / 1987.1.26. 국세청 훈령 제980호로 개정되면서 신설 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| holdout | 94누11347-1 | retroactiveApplied: some true → doctrine := .retroactivity, liabilityBefore := some true, re | 독립 재판단 불일치 |
