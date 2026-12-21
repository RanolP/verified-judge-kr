# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 77: 문제 없음 24, 경미(결과 영향 없음, 관례 문제) 48, 정정 필요 5.
- 반영 5행, 보류 0행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/cit67/calibration.tsv` | 32/35 (29) | 33/35 (30) |
| `scripts/cit67/holdout.tsv` | 21/37 (27) | 23/37 (29) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2010두11108-2 | realRep: (없음) → realRep := some false | 법인등기부상 대표자로 등재되어 있지 아니하고 괄호 안의 주주 등인 임원으로서의 요건도 갖추지 못한 자의 경우에는 설령 그 자가 법인의 경영을 사실상 지배하고 있다고 하더라도 위 규 |
| holdout | 92누3120-1 | realRep: none → realRep := some false | 정리회사의 관리인은 특별한 사정이 없는 한 위와 같은 경우에 있어 인정상여로 소득처분되는 법인의 대표자로는 볼 수 없다 |
| holdout | 92누7771-1 | outflow: none → outflow := some true | 부인된 가공의 자산이나 그에 대응하여 있었을 지출에 해당하는 금액만큼은 다른 특별한 사정이 없는 한 이미 사외 유출된 것으로서 그 유출된 경위와 내역이 불명한 경우에 해당 |
| holdout | 94누149-1 | outflow: none → outflow := some true | 적극적으로 매출의 은닉, 누락 및 원자재 매입의 가장을 지시하는 등으로 자금을 조성하여 그 상당액을 사외유출시켜 |
| holdout | 84누81-1 | recipient: none → recipient := some .representative | 퇴임한 대표이사에 대한 인정상여 처분에 터잡은 종합소득세 부과처분은 위법하다 |
