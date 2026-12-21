# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 119: 문제 없음 36, 경미(결과 영향 없음, 관례 문제) 78, 정정 필요 5.
- 반영 5행, 보류 0행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/vat6/calibration.tsv` | 24/29 (20) | 25/29 (21) |
| `scripts/vat6/holdout.tsv` | 59/77 (52) | 61/77 (55) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2004두10593-1 | transfereeTaxable: transfereeTaxable := some true → transfereeTaxable := some false | 소외인은 2002. 5. 11. 간이과세자로 숙박업 사업자등록 |
| holdout | 96누12627-1 | cause: cause := some .security → cause := some .sale | 담보권자가 양도담보 부동산을 환가처분으로 제3자에게 양도하는 것도 … 재화의 공급에 해당 |
| holdout | 86누422-1 | inputDeducted: none → inputDeducted := some false | 매입세액 중 임대용 예정면적 비율에 따른 액수를 공제(환급)받아왔으나 … 확정된 … 면적의 비율에 따라 매입세액공제액(환급세액)을 재계산하여 |
| holdout | 94누149-3 | inputDeducted: none → inputDeducted := some true | 그 사업과 관련하여 매입한 원자재 … 그 납부세액의 계산은 당연히 매입세액을 공제하고 계산하여야 하는 것임이 분명하다 |
| holdout | 85누517-1 | date: date := 19851126 → date := 19810415 | 1981.4.15 … 두산기업의 협의수용에 응함에 있어 … 당일 계약금 및 중도금조로 1,150,000,000원을 지급받으면서 |
