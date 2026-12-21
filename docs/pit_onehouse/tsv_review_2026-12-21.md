# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 121: 문제 없음 69, 경미(결과 영향 없음, 관례 문제) 46, 정정 필요 6.
- 반영 6행, 보류 0행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/pit_onehouse/holdout2.tsv` | 40/57 (39) | 41/57 (40) |
| `scripts/pit_onehouse/post_holdout.tsv` | 27/32 (29) | 28/32 (30) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2009두6537-1 | others[0].approval: some 20051129 → some 20030630 | 2003. 6. 30. 재건축사업계획승인을 받았으며 |
| calibration | 2010두13807-1 | others[0].approval: none → others := [{ kind := .entitlement, approval := some 20061228 | 2006. 12. 28. 관리처분계획인가를 받았다. 원고는 이 사건 제1, 2주택에 대하여 각 조합원입주권을 취득하였는데 |
| holdout | 91누12523-1 | residenceMonths: none → some 0 | 원고들 부부가 … 1세대로서 이 사건 부동산에 1년 이상 거주하였음을 인정하지 아니한 점에 관한 원심의 인정판단은 … 정당 |
| holdout | 92누5713-2 | residenceMonths: none → some 21 | 1987.12.24. 그 자리에 이 사건 주택을 신축하여 그 주택에서 1년 9개월 정도 거주하다가 1989.9.30. … 양도 |
| holdout | 92누14601-1 | residenceMonths: none → some 23 | 원고가 이 사건 아파트를 취득한 날인 87.11.20.로부터 3년 이상 거주하지 아니하고 이를 타에 양도 |
| holdout | 95누10150-1 | residenceMonths: none → residenceMonths := some 12 | 취득일로부터 … 양도일인 1992. 11. 10.까지의 기간은 3년에 미달함이 분명하므로 그 기간 동안의 거주 여부를 따질 것도 없이 |
