# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 146: 문제 없음 55, 경미(결과 영향 없음, 관례 문제) 72, 정정 필요 19.
- 반영 18행, 보류 1행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/pit96/holdout.tsv` | 98/124 (95) | 106/124 (95) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 98두5811-2 | date: 20000613 → date := 19901108 | 1989. 5. 29. … 매도 … 1990. 10. 18. … 토지거래허가를 받고 … 1990. 11. 8. … 소유권이전등기를 경료해 주었으나 |
| holdout | 96누860-2 | date: 19970211 → date := 19911119 | 같은 해 11. 19. 쌍방의 토지에 관하여 위 교환을 원인으로 한 소유권이전등기를 경료 |
| holdout | 97누6629-1 | date: 19990209 → date := 19920909 | 같은 해 9. 9.경 소외 2에게 이 사건 부동산을 대금 513,860,000원에 매도하고 같은 해 10. 20. 이에 따른 소유권이전등기 |
| holdout | 84누395-1 | actualFavorable: none → actualFavorable := some true | 실지거래가액에 의한 세액을 초과하는 부분은 취소되어야 할 것이라고 판시 |
| holdout | 80누429-1 | actualFavorable: none → actualFavorable := some true | 피고의 이건 부과처분중 실지거래가액을 기초로 하여 산출된 양도소득세의 금원을 초과한 과세처분은 위법 |
| holdout | 85누350-1 | actualFavorable: none → actualFavorable := some true | 오히려 원고는 이건 부동산에 관한 권리의 양도로 인하여 손해를 본 셈이 된다 |
| holdout | 86누568-1 | actualFavorable: none → actualFavorable := some true | 실지취득 및 양도가액을 기초로하여 … 계산하면 양도소득세액은 금 2,511,600원 … 위 인정세액을 초과하는 부분은 위법 |
| holdout | 84누244-1 | actualFavorable: none → actualFavorable := some false | 기준시가에 의하여 … 양도소득세 금 1,890,403원 … 을 각 초과하는 부분은 위법 / 양도소득세로 금 101,918,606원 … 추가로 고지 |
| holdout | 86누487-2 | actualFavorable: none → actualFavorable := some true | 기준시가 … 양도소득세 8,559,500원 … 부과 / 500,000원 … 매수 … 대금 3,000,000원 |
| holdout | 86누321-1 | actualFavorable: none → actualFavorable := some true | 실지거래가액에 의하여 계산한 양도차익에 따라 산출된 세액을 초과하는 부분은 위법 |
| holdout | 87누87-1 | actualFavorable: none → actualFavorable := some true | 그에 따라 그 세액을 산출하면 … 원고가 납부하여야 할 양도소득세 및 방위세가 없게 되므로 |
| holdout | 87누767-1 | decreeCase: none → decreeCase := some true | 원고가 법인인 소외 대영투자개발주식회사로부터 양도자산을 취득한 이상 … 실지거래가격에 의하여 양도차익을 계산하여야 |
| holdout | 81누393-3 | actualFavorable: none → actualFavorable := some true | 상속후 불과 2개월만인 1979.3.24 이를 소외 김만원에게 금 11,258,000원에 매도 … 상속 당시의 시가표준액인 금 9,065,277원으로 보아 |
| holdout | 89누1971-1 | actualFavorable: none → actualFavorable := some true | 취득가액에도 미치지 못하는 금 402,500,000원에 양도 |
| holdout | 90누1663-1 | date: date := 19901012 → date := 19870722 | 1987.7.22. 원고를 매도인 ... 매매계약이 이루어지고 당일 매매대금 전액이 위 회사로부터 원고에게 지급되었으며 |
| holdout | 90누9810-1 | actualKnown: none → actualKnown := some true | 원고는 같은 해 6.19. ... 지분을 평당 금 8,200원씩에 취득하여 같은 해 12.5. 소외 3에게 금 72,000,000원에 양도한 사실을 인정 |
| holdout | 93누852-1 | date: 19930716 → date := 19891216 | 1989.8.25. ... 매도하였다가 ... 같은 해 12.16. 그 소유권이전등기를 마치고 이를 양도한 사실 |
| holdout | 96누4022-1 | date: 19961210 → date := 19921229 | 1992. 12. 29. 소외 1에게 금 480,000,000원에 경락되어 1993. 7. 21. 그로 인한 소유권이전등기가 경료된 사실 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 2009두5237-1 | date: 20100429 → date := 20051231 | 독립 재판단 불일치 |
