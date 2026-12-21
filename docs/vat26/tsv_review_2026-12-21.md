# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 99: 문제 없음 53, 경미(결과 영향 없음, 관례 문제) 37, 정정 필요 9.
- 반영 8행, 보류 1행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/vat26/holdout.tsv` | 52/55 (52) | 54/55 (54) |
| `scripts/vat26/validation.tsv` | 7/8 (7) | 8/8 (8) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 99두10131-1 | incidental: incidental := some true → (incidental 삭제, none) | 위 각 용역의 공급은 위 빌딩전산화시스템 구축과 관련한 부가가치세 과세대상인 재화의 공급에 부수되는 공급에 불과하므로 |
| calibration | 2008두11594-1 | date: date := 20081009 → date := 20041231 | 피고는 2001년 제2기부터 2004년 제3기까지 … 피부관리사의 용역제공에 대한 대가부분 … 부가가치세를 부과 |
| calibration | 98두2713-1 | incidental: incidental := some true → (incidental 삭제, none) | 부가가치세 과세대상인 재화의 공급에 부수되는 업무를 지원한 것에 불과하므로 |
| holdout | 86누707-1 | separate: some true → separate := some false | 배합사료를 제조판매하는 사업에 부수하여 신용(금융)사업도 겸하여 … 준소비대차에 기한 이자인 것이 분명하고 … 면세되는 것이므로 |
| holdout | 95누9877-1 | licensed: licensed := some false → (licensed 삭제, none) | 용역을 제공함에 있어 법률상의 자격이 있어야만 한다는 특별한 사정이 없는 이상 … 비록 그러한 자격이 없다고 하더라도 … 면세대상에 해당한다 |
| holdout | 95누17793-1 | licensed: some false → (licensed 삭제, 곧 none) | 위 제1호 (다)목 소정의 설계용역을 제공함에 있어서는 달리 특별한 사정이 없는 한 위와 같은 자격을 요하는 것은 아니라고 봄이 상당하다 |
| holdout | 96누17769-2 | date: 19970826 → date := 19941231 | 1992년부터 1994년까지의 각 기별 부가가치세를 부과한 사실 |
| validation | 2025두35626-2 | incidental: incidental := some true → incidental := some false; inScope: (없음) → inScope := some false | 별개 사업장의 이 사건 꽃 장식의 공급은 본점 사업장의 결혼예식용역 공급에 부수하여 공급되는 것으로서 본점 사업장의 결혼예식용역 공급에 포함된다 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 2013두932-3 | inScope: inScope := some false → inScope := none | 독립 재판단 불일치 |
