# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 54: 문제 없음 36, 경미(결과 영향 없음, 관례 문제) 16, 정정 필요 2.
- 반영 2행, 보류 0행.

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2012두12822-1 | claimDate: none → claim := .ordinary none none, claimDate := some 20090408 | 원고들의 상속세 법정신고기한으로부터 3년의 경정청구기간이 경과하기 전인 2009. 4. 8. 이 사건 증액경정처분이 있었던 사실 |
| validation | 2014두5514-1 | claim: subsequent .incomeUnrealized none → .subsequent .incomeUnrealized (some 20110216) | 2011. 2. 16. 추징금 8,800만 원을 모두 납부한 사실 |
