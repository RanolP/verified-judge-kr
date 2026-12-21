# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 65: 문제 없음 48, 경미(결과 영향 없음, 관례 문제) 15, 정정 필요 2.
- 반영 2행, 보류 0행.

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| validation | 2016도21034-1 | injuryOnly: none → injuryOnly := some true | 사건명: 업무상과실치상 / 교통사고처리 특례법 제4조 제1항을 적용하여 공소를 기각한 |
| validation | 2016도21034-2 | injuryOnly: none → injuryOnly := some true | 피고인 1은 ... 형법 제268조에서 정한 업무상과실치상의 죄책을 진다 |
