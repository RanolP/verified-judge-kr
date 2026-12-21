# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 125: 문제 없음 49, 경미(결과 영향 없음, 관례 문제) 72, 정정 필요 4.
- 반영 4행, 보류 0행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/nts14/validation.tsv` | 43/50 (42) | 46/50 (44) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| validation | 2015두55134-2 | bySubstance: some true → bySubstance := some false | 이 사건 6개 상위투자자들은 … 구 법인세법상 외국법인에 해당하고, … 최종투자자들을 실질적인 귀속자로 볼 수는 없다 |
| validation | 2017두59253-2 | bySubstance: some true → bySubstance := some false | 이 사건 배당소득은 이 사건 상위투자자들에게 귀속된다고 봄이 상당하며, 그 최종투자자들을 실질적인 귀속자로 볼 수는 없다 |
| validation | 2013두21373-2 | bySubstance: some true → bySubstance := some false | 양수인을 내세운 것에는 아무런 조세회피의 목적이 없다면 특별한 사정이 없는 한 그 양도의 사법상 효과를 양수인에게 귀속시키는 것까지 부인할 것은 아니므로 |
| validation | 2017두41313-2 | gap: none → gap := some false | 나아가 살펴보더라도 이 사건 부동산의 양도로 인한 법인세의 납세의무자가 원고라는 원심의 판단에 상고이유 주장과 같은 잘못이 없다 |
