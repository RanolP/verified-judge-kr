# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 165: 문제 없음 127, 경미(결과 영향 없음, 관례 문제) 32, 정정 필요 6.
- 반영 4행, 보류 2행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/defamation/validation.tsv` | 59/63 (50) | 59/63 (51) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2008도6515-3 | isFact: true(기본값) → isFact := false | 소극적인 확인답변에 불과하므로 명예훼손죄에서 말하는 사실의 적시라고 할 수 없고 |
| calibration | 2001도1012-2 | charge: .insult → charge := .fact | 사건명: 출판물에의한명예훼손·공직선거및선거부정방지법위반·명예훼손 / '피해자를 모욕하거나 그의 명예를 훼손하였다고 인정' |
| validation | 2019도13404-2 | knewFalsity: (기본값 true) → knewFalsity := false | 피고인이 그와 같은 사실이 허위임을 인식하였다는 점이 합리적 의심을 할 여지가 없을 정도로 증명되었다고 볼 수 없다 / 공소외 3의 관여 내지 묵인이 없이는 ... 범행이 일어날  |
| validation | 2017도16939-1 | press: (기본값 true) → press := false | 검사가 제출한 증거들만으로 이 부분 공소사실의 기본 전제가 합리적 의심의 여지 없이 증명되었다고 보기 어렵다 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| validation | 2017도19229-2 | socialNorm: (기본값 false) → socialNorm := true | 독립 재판단 불일치 |
| validation | 2020도8421-1 | belief: none → belief := some .proven | 독립 재판단 불일치 |
