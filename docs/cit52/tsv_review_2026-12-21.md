# 판례 사실관계 TSV 검토 (2026-12-21)

판결문(legalize-kr/precedent-kr)과 TSV 행을 하위 에이전트(모델)가 전수 대조했다. 사람 검토가 아니다. 방법과 전체 합계는 [`docs/tsv_review_2026-12-21.md`](../tsv_review_2026-12-21.md).

- 행 258: 문제 없음 134, 경미(결과 영향 없음, 관례 문제) 90, 정정 필요 34.
- 반영 25행, 보류 9행.

## 재현 수 변화 (calibrated, 괄호는 literal)

| 표 | 원 추출 | 정정 후 |
|---|---|---|
| `scripts/cit52_holdout.tsv` | 41/44 (None) | 42/44 (None) |

## 반영한 정정

| 집합 | 쟁점 | 필드: 원 → 정정 | 판결문 근거 |
|---|---|---|---|
| calibration | 2003두1059-2 | actDate: some 19901010 → actDate := some 19920525 | 1992. 5. 25.경 원고 회사는 원고 주주들로부터 골프장에 편입된 토지들을 매수하는 매매계약을 체결하여 |
| calibration | 2002두1588-2 | rationality: present "현저한 저가 아님" → (필드 삭제: rationality 기본값 .noSpecialCircumstance) | 1996. 5.에 PX제품을 공급한 가격은 시가보다 현저하게 낮은 가격이라고 보기에 부족하다는 이유로 |
| calibration | 2003두13267-2-나 | rationality: .present "경영권 확보 목적" → .present "계열사 연대보증채무 부담 경감과 담보주식 회수로 채무 변제"; act: - → 19970523 | 원고로서도 소외 2가 가져간 50억 원을 변제받을 수 있고 … 220억 원 상당의 대출금채무를 면할 수 있게 되므로 |
| calibration | 2005두14257-3 | act: 19971013 → - | 원고 회사들이 이 사건 신주인수권을 취득한 1997. 10. 13. |
| calibration | 2006두15530-2 | act: 19980930 → - (facts에 actBefore := some 19981001) | 그 때부터 이 사건 후순위사채의 이자율이 당좌대월이자율보다 상회하기 직전인 1998. 9. 30.까지의 기간 |
| calibration | 99두3423-1 | fyStart: some 19900101 → fyStart := some 19890701 | 1989. 7. 1.부터 1990. 6. 30.까지의 사업연도(이하 '1990 사업연도'라 한다) |
| calibration | 2007두5646-1 | act: actBefore := some 20010101 → actBefore := some 20020101 | 1998사업연도에 3억여 원 … 2001사업연도에 10억여 원 상당의 물품을 각 판매 |
| calibration | 99두3423-2 | fyStart: some 19900101 → fyStart := some 19890701 | 1989. 7. 1.부터 1990. 6. 30.까지의 사업연도(이하 '1990 사업연도'라 한다) |
| calibration | 2007두14978-1 | act: 19941129 → 19960512; fy: - → 19960101 (선택) | 부당행위계산에 해당하는지 여부 결정의 기준시기는 거래 당시 … 1996. 5. 12. … 매매대금을 … 8,700,000,000원으로 확정 |
| calibration | 2010두1484-2 | act: 20050907 → - , actBefore := some 20000908 | 주식매수선택권의 부여가 저가양도로서 부당행위계산 부인의 대상이 되는지 여부는 … 행사 시기가 아니라 그 부여 시기를 기준 … 계약 체결 당시의 구 증권거래법 시행령(2000. 9. |
| calibration | 2008두15541-1 | facts: kind := .underpricedLending, price := .deviates → kind := .otherBenefit | 제2 회사채의 경우 비록 이자율이 당시의 당좌대월이자율보다 높기는 했지만 원리금의 회수가능성이 현저히 떨어지는 상황 |
| calibration | 2008두8994-1 | act: 19991201 → - | 원고는 1999. 12. 1. 소외 2 주식회사의 유상증자 시 발생한 실권주 … 인수 (쟁점 2, 소외 1 주식회사 신주 인수 일자는 판결에 없음) |
| calibration | 2008두8994-2 | kind: .capitalTxn → kind := .newShareOverpriced; fy: - → 19990101 | 신주를 시가보다 높은 가액으로 인수함으로써 실권주주에게 이익을 분여한 경우 … 제88조 제1항 제8호 (나)목 |
| calibration | 2008두9577-1-가 | price: .amounts 45100 56300 1750000 → price := .amounts 45100 56300 175000 | LG LCD의 주식 합계 175,000주 |
| calibration | 2010두4599-2-가 | act: 19991117 → - | 원고의 1999. 11. 17.자 ☆☆☆에 대한 ▽▽▽ 주식 양도를 부당행위계산부인하여 |
| calibration | 2013두20127-2 | assetUnprofitable: (기본값 true) → assetUnprofitable := false | 원고가 매입한 이 사건 아파트와 호텔을 원고의 수익과 전혀 관련이 없는 자산에 해당한다거나 … 할 수 없고 |
| holdout | 87누332-1 | expect: deny → undetermined | 부당행위계산부인의 대상이 된다고 볼 여지도 있고 … 전혀 심리를 하지 아니한 채 … 심리미진 등의 위법 |
| holdout | 95누5301-3 | actDate: none (actBefore := some 19890101) → actDate := some 19880531 | 원고는 … 현대엔진의 주식을 1988. 5. 31. 특수관계자인 소외 4에게 주당 8,500원씩 1,800,000주를 양도하였다. |
| holdout | 95누18697-1 | actDate: 19910612 → actDate := some 19911001 | 1991. 10. 1. 소외 한국피자헛 주식회사(이하 소외 회사라고 한다)에 영업권의 대가는 따로 지급받지 아니한 채 … 양도 |
| holdout | 95누8751-1 | actDate: 19881012 → actDate := some 19881228 | 1988. 12. 28. 소외 회사는 자본금 700,000,000원을 증자하면서 … 원고는 위 신주인수를 위하여 당시 감정가액이 금 841,500,000원인 이 사건 토지를 현물출 |
| holdout | 91누13571-3 | actDate: 19860207 → fyStart := some 19870101, actDate := some 19870907 | 1987.9.7.경 주식소각과 감자결의를 할 무렵에 주식소각을 전제로 자기주식을 일시 취득한 것으로 보아야 할 것이다 |
| validation | 2017두47519-1 | act: 20090603 → 20090724 | 원고는 2009. 7. 24. 에듀아크와 사이에 … 이 사건 주식을 대금 60억 원 … 에 양수하되 |
| validation | 2017두44084-1 | act: 20050719 → 20100701 | 원고는 2010. 7. 1.경부터 2011. 8. 1.경까지 ZAD로부터 이 사건 주식을 풋백옵션 행사가액에 매입하였고(이하 ‘이 사건 거래’라 한다) |
| validation | 2018두33005-1 | actBefore: some 20090101 → some 20120101 | 엠비씨아카데미는 2007년부터 2011년까지(이하 ‘이 사건 과세기간’이라 한다) … 상표를 … 사용하였고 |
| validation | 2022두31570-4 | actBefore: some 20120101 → some 20150101 | 동부그룹의 계열사들이 2010년부터 2014년까지 이 사건 상표를 사용한 것 |

## 보류한 정정 후보

| 집합 | 쟁점 | 제안 | 보류 이유 |
|---|---|---|---|
| calibration | 2014두4719-2 | act: 20070102 → - | 정정하면 보정용 재현이 깨져 보류(규칙 고정 원칙) |
| calibration | 2003두12493-1 | mp: comparables := [{ ref := .dev, unrelated := false  → comparables := [{ ref := .dev, unrelated := false, normal := | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| calibration | 2007두17892-1 | mp: price := none → price := some 146, qty := 7750000; mp: supplementary := some .dev → supplementary := some (.amt 243) | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| calibration | 2005두14257-3 | mp: comparables 없음 → basis := .goods { asset := .listedShare, listedClose := some | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| calibration | 2010두19294-1-(2) | mp: basis := .loan { agreed := 800, overdraft := 1100  → basis := .loan { agreed := 800, overdraft := 1100, toBusines | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| holdout | 91누13205-1 | mp.basis.comparables: [] (기본값) → basis := .goods { asset := .unlistedShare, comparables := [{ | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| holdout | 2004누2804-1 | mp: comparables := [{ ref := .dev, similar := false }] → comparables := [{ ref := .nodev, similar := false }] | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| validation | 2019두38472-1 | mp.basis.dealWithControl: false(기본값) → price := some 33531, qty := 1500000, basis := .goods { asset | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
| validation | 2019두38472-2 | mp.basis.dealWithControl: false(기본값) → price := some 33531, qty := 1500000, basis := .goods { asset | cit52_full 표는 Lean `#eval`로 다시 만들어야 해 보류 |
