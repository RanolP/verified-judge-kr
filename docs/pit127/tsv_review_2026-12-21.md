# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 86: 문제 없음 44, 경미(결과 영향 없음, 관례 문제) 39, 정정 필요 3.
- 반영 2행, 보류 1행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/pit127/calibration.tsv` | 22/27 (21) | 23/27 (22) |
| `scripts/pit127/validation.tsv` | 32/44 (32) | 33/44 (33) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2008두9959-2 | subject: some true → subject := some false | 원고가 해외수출자에게 실제로 지급한 유산스 이자만이 법인세 원천징수대상이 되는 이자소득에 해당한다고 보아 |
| validation | 2017두33008-1 | subject: subject := some true → subject := some false | 우리 법인세법상 국내원천소득에 해당하는 사용료 소득일지라도 헝가리의 수익적 소유자인 거주자에게 지급되는 경우에는 국내에서 과세될 수 없다 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 2006두7904-2 | payer: none → payer := some false; paid: none → paid := some false; expect: lawful → unlawful | 독립 재판단 불일치 |
