# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 74: 문제 없음 22, 경미(결과 영향 없음, 관례 문제) 46, 정정 필요 6.
- 반영 3행, 보류 3행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/cit19/calibration.tsv` | 41/43 (41) | 43/43 (42) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2005두12251-2 | business: none → business := some false | 나머지 부분은 제출된 증거만으로는 원고의 위 주장을 인정하기에 부족하다는 이유로 손금산입 대상이 되지 않는다 |
| calibration | 2005두11234-2 | date: date := 20070628 → date := 19981231 | 원고가 1998 사업연도에 임직원들에게 원고 소유 물건의 화재공제 등 가입에 따른 공제권유비(이하 ‘물건공제권유비’라 한다)로 202,362,812원을 |
| calibration | 2013두673-1 | disallowed: none → disallowed := some true | 주식소각의 목적에서 자기주식 취득의 대가로 지급한 금액은 자본의 환급에 해당할 뿐 손익거래로 인하여 발생하는 손금에 해당하지 않는다 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| holdout | 88누6412-1 | spent: spent := some true → spent := some false | 독립 재판단 불일치 |
| holdout | 83누4-1 | expense: expense := some .donation → expense := some .other | 독립 재판단 불일치 |
| holdout | 84누34-1 | disallowed: none → disallowed := some true; date: date := 19840724 → date := 19811231 | 해석 문제만 있어 보류 |
