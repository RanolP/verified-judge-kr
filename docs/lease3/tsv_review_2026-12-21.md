# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 156: 문제 없음 75, 경미(결과 영향 없음, 관례 문제) 75, 정정 필요 6.
- 반영 4행, 보류 2행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/lease3/holdout.tsv` | 34/45 (31) | 36/45 (33) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| holdout | 92다30597-1 | beforeSenior: none → beforeSenior := some false | 확정일자를 부여받은 날짜가 가압류일자보다 늦은 이 사건의 경우에는 가압류채권자가 선순위 |
| holdout | 98마1031-1 | beforeSenior: beforeSenior := some false → beforeSenior := some true | 낙찰대금지급기일 이전에 선순위 근저당권이 다른 사유로 소멸한 경우에는 ... 임차권의 대항력이 소멸하지 아니한다 |
| holdout | 98다34584-1 | maintained: maintained := some false → maintained := some true | 재전입한 때로부터 새로운 대항력이 다시 발생하며 ... 재전입 이후에 그 주택에 관하여 담보물권을 취득한 자보다 우선하여 보증금을 변제받을 수 있다 |
| holdout | 99다15597-1 | date: date := 19990903 → date := 19941018 | 같은 해 10. 24.(같은 해 10. 18.의 오기로 보인다.) ... 주민등록 전입신고를 마치고 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 2012다93794-1 | genuine: none → genuine := some false | 독립 재판단 불일치 |
| holdout | 90다카315-1 | claimFiled: some false → (claimFiled 삭제 → none) | 독립 재판단 불일치 |
