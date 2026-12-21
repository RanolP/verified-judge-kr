import VerifiedJudgeKr.CIT52.Full

/-!
# 제87조·제89조: hold-out 판례 (개봉 이력 있음)

`scripts/cit52_full_holdout.tsv`와 `scripts/cit52_holdout.tsv`에서 `scripts/cit52_full_cases.py`가 생성했다. 직접 고치지 않는다.

* `_rel_*`: 특수관계 판단(`RP.literal`, `RP.calibrated`)이 판례의 판단과 같은가.
* `_price_*`: 시가 사실인정(`MP.literal`, `MP.calibrated`)이 판례의 인정과 같은가.
* `_literal`, `_calibrated`: 제87조·제89조 판단을 제52조 규칙에 넣은 결론이 판례 결론과 같은가.
* 재현하지 못한 것은 `_fails`로 끝나고 `≠`를 증명한다.
-/

namespace VJK.CIT52.Full
namespace Holdout

/-- 90누5504-1 (선고 19901127). 발행주식 98% 이상을 소유한 대주주. -/
def «90누5504-1» : Facts :=
  { base := { citation := { lawBefore := some 4020, decreeBefore := none }, fyStart := some 19850101, actDate := none, kind := .otherBenefit },
    rp := some { citation := { lawBefore := some 4020, decreeBefore := none }, fyStart := some 19850101, actDate := none, fromTaxpayer := [.shareholder { permille := some 980 }] } }

/-- 92누6211-1 (선고 19921222). 대표이사 대주주(40.2%)의 처이자 주주(8.1%). 제조회사 직접 구입가격보다 약 5% 높게 매입. -/
def «92누6211-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19890101, actDate := some 19881101, kind := .overpricedPurchase, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19890101, actDate := some 19881101, fromTaxpayer := [.shareholder { permille := some 81 }, .shareholderRelative { permille := some 402 }] },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19890101, actDate := some 19881101, kind := .overpricedPurchase, basis := .goods { comparables := [{ ref := .dev }] } } }

/-- 94누1913-1 (선고 19950210). 대표이사. -/
def «94누1913-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 13541 }, fyStart := none, actDate := some 19881207, kind := .underpricedLending, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := some 13541 }, fyStart := none, actDate := some 19881207, fromTaxpayer := [.officerOrEmployee] } }

/-- 95누7260-1 (선고 19960712). 주식 전부를 양수한 출자자. 양도 당시 개별공시지가. -/
def «95누7260-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19920101, actDate := some 19920820, kind := .underpricedTransfer, price := .amounts 227295000 50801575 },
    rp := some { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19920101, actDate := some 19920820, fromTaxpayer := [.shareholder { permille := some 1000 }] },
    mp := some { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19920101, actDate := some 19920820, kind := .underpricedTransfer, price := some 50801575, basis := .goods { supplementary := some (.amt 227295000) } } }

/-- 95누18697-1 (선고 19970528). 주식 전부를 소유한 주주이자 이사들. -/
def «95누18697-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19910101, actDate := some 19910612, kind := .otherBenefit },
    rp := some { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19910101, actDate := some 19910612, fromTaxpayer := [.shareholder { tiedToController := true }, .officerOrEmployee] } }

/-- 2004누2804-1 (선고 20070621). 대표이사이자 47% 대주주. 인근 거래사례는 배척, 감정가액이 시가. -/
def «2004누2804-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15797 }, fyStart := some 19960101, actDate := some 19950825, kind := .overpricedPurchase, price := .amounts 1930880000 8700000000 },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15797 }, fyStart := some 19960101, actDate := some 19950825, fromTaxpayer := [.officerOrEmployee, .shareholder { permille := some 470 }] },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15797 }, fyStart := some 19960101, actDate := some 19950825, kind := .overpricedPurchase, price := some 8700000000, basis := .goods { comparables := [{ ref := .dev, similar := false }], appraisals := [.amt 1930880000] } } }

/-- 91누5440-1 (선고 19911227). 주주이자 이사. -/
def «91누5440-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .otherBenefit },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, fromTaxpayer := [.officerOrEmployee, .shareholder {}] } }

/-- 94누8013-1 (선고 19941223). 출자자이자 이사. 분양계약서상 안분 가액은 정상 거래가격이 아님(감정가액으로 판단해야). -/
def «94누8013-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19910101, actDate := some 19900827, kind := .overpricedPurchase, price := .notProven },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19910101, actDate := some 19900827, fromTaxpayer := [.officerOrEmployee, .shareholder {}] },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19910101, actDate := some 19900827, kind := .overpricedPurchase, basis := .goods { comparables := [{ ref := .dev, normal := false }] } } }

/-- 97누19229-1 (선고 19980724). 100% 출자자. 비교가능 제3자 가격 등을 쓸 수 없어 기타 합리적 방법(평균이익률 분할)으로 산정한 가격을 수긍. -/
def «97누19229-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14468 }, fyStart := some 19890101, actDate := none, kind := .overpricedPurchase, price := .deviates, actBefore := some 19920101 },
    rp := some { citation := { lawBefore := none, decreeBefore := some 14468 }, fyStart := some 19890101, actDate := none, fromTaxpayer := [.shareholder { permille := some 1000 }] },
    mp := some { citation := { lawBefore := none, decreeBefore := some 14468 }, fyStart := some 19890101, actDate := none, kind := .overpricedPurchase, basis := .asserted } }

/-- 92누1971-1 (선고 19921027). 주주(출자자). 제3자 간 정상 거래가격(주당 15,000원 정도)이 시가. -/
def «92누1971-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19880614, kind := .underpricedTransfer, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19880614, fromTaxpayer := [.shareholder {}] },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19880614, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .dev }] } } }

/-- 92누9012-1 (선고 19930527). 개인주주들. 비상장주식 보충적 평가. -/
def «92누9012-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19880101, actDate := some 19880319, kind := .underpricedTransfer, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19880101, actDate := some 19880319, fromTaxpayer := [.shareholder {}] },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19880101, actDate := some 19880319, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, supplementary := some .dev } } }

/-- 95누3589-1 (선고 19951226). 출자자. -/
def «95누3589-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14468 }, fyStart := none, actDate := none, kind := .delayedCollection, price := .notProven, rationality := .present "지연이자 약정, 최대 거래처 관리를 통한 수주 확대" },
    rp := some { citation := { lawBefore := none, decreeBefore := some 14468 }, fyStart := none, actDate := none, fromTaxpayer := [.shareholder {}] } }

/-- 91누8555-1 (선고 19920331). 구 시행령 제46조 제1항 제1호(출자자). -/
def «91누8555-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19870101, actDate := none, kind := .otherBenefit, rationality := .present "광고비 부담을 전제로 공급가격·이윤율을 정한 독점공급 계약" },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19870101, actDate := none, fromTaxpayer := [.shareholder {}] } }

/-- 89누8095-1 (선고 19900511). 구 시행령 제46조 제1항 제1호(출자자). -/
def «89누8095-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19850101, actDate := none, kind := .delayedCollection, price := .deviates, actBefore := some 19870101, rationality := .present "유일한 대량 거래처의 효율적 관리" },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19850101, actDate := none, fromTaxpayer := [.shareholder {}] } }

/-- 87누332-1 (선고 19900227). 모회사 등 출자자. -/
def «87누332-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19820101, actDate := none, kind := .contributionBurden, actBefore := some 19830101, rationality := .unexamined },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19820101, actDate := none, fromTaxpayer := [.shareholder {}] } }

/-- 90누7432-1 (선고 19910111). 원고가 주식 30%·약 28%를 소유한 회사들에 무상 대여. 당좌대월이자율 11.5%. -/
def «90누7432-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19810101, actDate := some 19821217, kind := .underpricedLending, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19810101, actDate := some 19821217, fromTaxpayer := [.investee (some 0) 300], fromCounterparty := [.shareholder { permille := some 280 }] },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19810101, actDate := some 19821217, kind := .underpricedLending, basis := .loan { agreed := 0, overdraft := 1150 } } }

/-- 2010구합26056-1 (선고 20110401). 원고가 74%를 보유한 자회사. -/
def «2010구합26056-1» : Facts :=
  { base := { citation := { lawBefore := some 9267, decreeBefore := some 18174 }, fyStart := some 20030101, actDate := some 20030930, kind := .badAsset, rationality := .present "합병에 따른 채권 포괄승계와 일시적 회계처리" },
    rp := some { citation := { lawBefore := some 9267, decreeBefore := some 18174 }, fyStart := some 20030101, actDate := some 20030930, fromTaxpayer := [.investee (some 0) 740], fromCounterparty := [.shareholder { permille := some 740 }] } }

/-- 2001구419-1 (선고 20010724). 동일인·가족이 30% 이상 출자한 계열회사. 신주 보충적 평가액 0원. -/
def «2001구419-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960723, kind := .newShareOverpriced, price := .amounts 0 2800000000 },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960723, fromTaxpayer := [.investee (some 300)] },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19960101, actDate := some 19960723, kind := .newShareOverpriced, price := some 2800000000, basis := .goods { asset := .unlistedShare, supplementary := some (.amt 0) } } }

/-- 2000구4667-1 (선고 20001124). 구 시행령 제46조 제1항 제3호 특수관계자. -/
def «2000구4667-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := some 19950410, kind := .underpricedTransfer, price := .deviates },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := some 19950410, fromTaxpayer := [.investee (some 300)] } }

/-- 2000구4667-2 (선고 20001124). 제1심은 경영권과 함께 매각한 가격을 시가로 인정(상고심 2001두9394에서 배척된 판단). -/
def «2000구4667-2» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := some 19950410, kind := .underpricedTransfer, price := .amounts 13950000000 186000000 },
    rp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := some 19950410, fromTaxpayer := [.investee (some 300)] },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 15970 }, fyStart := some 19950101, actDate := some 19950410, kind := .underpricedTransfer, price := some 186000000, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .amt 13950000000, controlPremium := true }] } } }

/-- 91누87-1 (선고 19910723). 구 시행령 제46조 제1항 제3호. 전기공사업면허의 시세. -/
def «91누87-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19861002, kind := .underpricedTransfer, price := .deviates },
    rp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19861002, fromTaxpayer := [.investee (some 300)] },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19861002, kind := .underpricedTransfer, basis := .goods { comparables := [{ ref := .dev }] } } }

/-- 95누5301-1 (선고 19960510). 합병 완료 시점 기준·형식상 계상 자산을 포함한 과세관청 평가 배척. -/
def «95누5301-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19860101, actDate := some 19860911, kind := .underpricedTransfer, price := .notProven },
    mp := some { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19860101, actDate := some 19860911, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, supplementary := some .dev, supplementaryLawful := false } } }

/-- 95누5301-2 (선고 19960510). 1년 뒤 공모가는 양도 당시 시가가 아님. 보충적 평가로 판단. -/
def «95누5301-2» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19880101, actDate := some 19880525, kind := .underpricedTransfer, price := .withinMarket },
    mp := some { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19880101, actDate := some 19880525, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .dev, similar := false }], supplementary := some .nodev } } }

/-- 95누5301-3 (선고 19960510). 질권·양도담보 규정을 잘못 적용한 과세관청 평가 배척. -/
def «95누5301-3» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19880101, actDate := none, kind := .underpricedTransfer, price := .notProven, actBefore := some 19890101 },
    mp := some { citation := { lawBefore := none, decreeBefore := some 14080 }, fyStart := some 19880101, actDate := none, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, supplementary := some .dev, supplementaryLawful := false } } }

/-- 97누15821-1 (선고 19990129). 거래 당시 배율방법 평가액. -/
def «97누15821-1» : Facts :=
  { base := { citation := { lawBefore := some 5581, decreeBefore := some 14468 }, fyStart := some 19920101, actDate := some 19890210, kind := .underpricedTransfer, price := .amounts 67893000 16733000 },
    mp := some { citation := { lawBefore := some 5581, decreeBefore := some 14468 }, fyStart := some 19920101, actDate := some 19890210, kind := .underpricedTransfer, price := some 16733000, basis := .goods { supplementary := some (.amt 67893000) } } }

/-- 2008구합41335-1 (선고 20090311). 담보 목적 감정가액은 채택하지 않고 보충적 평가(개별공시지가). -/
def «2008구합41335-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 18174 }, fyStart := some 20030101, actDate := some 20031202, kind := .underpricedTransfer, price := .amounts 9417485000 7553837500 },
    mp := some { citation := { lawBefore := none, decreeBefore := some 18174 }, fyStart := some 20030101, actDate := some 20031202, kind := .underpricedTransfer, price := some 7553837500, basis := .goods { supplementary := some (.amt 9417485000) } } }

/-- 90누1014-2 (선고 19900424). 세무공무원이 막연히 작성한 조사서 가격. -/
def «90누1014-2» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .underpricedTransfer, price := .notProven },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := none, kind := .underpricedTransfer, basis := .asserted } }

/-- 91누13205-1 (선고 19920922). 보충적 평가에 따른 공인회계사 평가액이 정당. -/
def «91누13205-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19830101, actDate := some 19831231, kind := .underpricedTransfer, price := .withinMarket },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := some 19830101, actDate := some 19831231, kind := .underpricedTransfer, basis := .goods { asset := .unlistedShare, supplementary := some .nodev } } }

/-- 95누8751-1 (선고 19960726). 감정가액을 시가로 볼 수 있음. -/
def «95누8751-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := some 12878 }, fyStart := none, actDate := some 19881012, kind := .underpricedTransfer, price := .amounts 841500000 700000000, rationality := .present "합작조건 변경·50:50 합작으로 이익분여 이유 없음" },
    mp := some { citation := { lawBefore := none, decreeBefore := some 12878 }, fyStart := none, actDate := some 19881012, kind := .underpricedTransfer, price := some 700000000, basis := .goods { appraisals := [.amt 841500000] } } }

/-- 97누195-1 (선고 19971114). 특수상황의 매입가는 시가가 아님. 보충적 평가액보다 높게 양도. -/
def «97누195-1» : Facts :=
  { base := { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19910920, kind := .underpricedTransfer, price := .amounts 4704784000 4981340000 },
    mp := some { citation := { lawBefore := none, decreeBefore := none }, fyStart := none, actDate := some 19910920, kind := .underpricedTransfer, price := some 4981340000, basis := .goods { asset := .unlistedShare, comparables := [{ ref := .dev, normal := false }], supplementary := some (.amt 4704784000) } } }

/-- 2022두42020-4 (선고 20260812). 과세관청이 든 사외협력사 거래단가는 시가로 인정하기 어려움. -/
def «2022두42020-4» : Facts :=
  { base := { citation := { lawBefore := some 16008, decreeBefore := some 26981 }, fyStart := none, actDate := none, kind := .overpricedBorrowing, price := .notProven, rationality := .present "경제적 합리성 결여 증명 부족" },
    mp := some { citation := { lawBefore := some 16008, decreeBefore := some 26981 }, fyStart := none, actDate := none, kind := .overpricedBorrowing, basis := .goods { comparables := [{ ref := .dev, similar := false }] } } }

theorem «90누5504-1_rel_literal» : («90누5504-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «90누5504-1_rel_calibrated» : («90누5504-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «90누5504-1_literal» : literal «90누5504-1» = Verdict.deny := by decide
theorem «90누5504-1_calibrated» : calibrated «90누5504-1» = Verdict.deny := by decide

theorem «92누6211-1_rel_literal» : («92누6211-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «92누6211-1_rel_calibrated» : («92누6211-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «92누6211-1_price_literal» : («92누6211-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «92누6211-1_price_calibrated» : («92누6211-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «92누6211-1_literal» : literal «92누6211-1» = Verdict.deny := by decide
theorem «92누6211-1_calibrated» : calibrated «92누6211-1» = Verdict.deny := by decide

theorem «94누1913-1_rel_literal» : («94누1913-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «94누1913-1_rel_calibrated» : («94누1913-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «94누1913-1_literal» : literal «94누1913-1» = Verdict.deny := by decide
theorem «94누1913-1_calibrated» : calibrated «94누1913-1» = Verdict.deny := by decide

theorem «95누7260-1_rel_literal» : («95누7260-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «95누7260-1_rel_calibrated» : («95누7260-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «95누7260-1_price_literal» : («95누7260-1».mp.bind MP.literal) = (some (.amounts 227295000 50801575 1)) := by decide
theorem «95누7260-1_price_calibrated» : («95누7260-1».mp.bind MP.calibrated) = (some (.amounts 227295000 50801575 1)) := by decide
theorem «95누7260-1_literal» : literal «95누7260-1» = Verdict.deny := by decide
theorem «95누7260-1_calibrated» : calibrated «95누7260-1» = Verdict.deny := by decide

theorem «95누18697-1_rel_literal» : («95누18697-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «95누18697-1_rel_calibrated» : («95누18697-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «95누18697-1_literal» : literal «95누18697-1» = Verdict.deny := by decide
theorem «95누18697-1_calibrated» : calibrated «95누18697-1» = Verdict.deny := by decide

theorem «2004누2804-1_rel_literal» : («2004누2804-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2004누2804-1_rel_calibrated» : («2004누2804-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2004누2804-1_price_literal_fails» : («2004누2804-1».mp.bind MP.literal) ≠ (some (.amounts 1930880000 8700000000 1)) := by decide
theorem «2004누2804-1_price_calibrated» : («2004누2804-1».mp.bind MP.calibrated) = (some (.amounts 1930880000 8700000000 1)) := by decide
theorem «2004누2804-1_literal» : literal «2004누2804-1» = Verdict.deny := by decide
theorem «2004누2804-1_calibrated» : calibrated «2004누2804-1» = Verdict.deny := by decide

theorem «91누5440-1_rel_literal» : («91누5440-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «91누5440-1_rel_calibrated» : («91누5440-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «91누5440-1_literal» : literal «91누5440-1» = Verdict.deny := by decide
theorem «91누5440-1_calibrated» : calibrated «91누5440-1» = Verdict.deny := by decide

theorem «94누8013-1_rel_literal» : («94누8013-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «94누8013-1_rel_calibrated» : («94누8013-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «94누8013-1_price_literal_fails» : («94누8013-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «94누8013-1_price_calibrated» : («94누8013-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «94누8013-1_literal_fails» : literal «94누8013-1» ≠ Verdict.noDeny := by decide
theorem «94누8013-1_calibrated» : calibrated «94누8013-1» = Verdict.noDeny := by decide

theorem «97누19229-1_rel_literal» : («97누19229-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «97누19229-1_rel_calibrated» : («97누19229-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «97누19229-1_price_literal» : («97누19229-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «97누19229-1_price_calibrated_fails» : («97누19229-1».mp.bind MP.calibrated) ≠ (some (.deviates none)) := by decide
theorem «97누19229-1_literal» : literal «97누19229-1» = Verdict.deny := by decide
theorem «97누19229-1_calibrated_fails» : calibrated «97누19229-1» ≠ Verdict.deny := by decide

theorem «92누1971-1_rel_literal_fails» : («92누1971-1».rp.map RP.literal) ≠ some RP.Verdict.related := by decide
theorem «92누1971-1_rel_calibrated_fails» : («92누1971-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «92누1971-1_price_literal» : («92누1971-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «92누1971-1_price_calibrated» : («92누1971-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «92누1971-1_literal_fails» : literal «92누1971-1» ≠ Verdict.deny := by decide
theorem «92누1971-1_calibrated_fails» : calibrated «92누1971-1» ≠ Verdict.deny := by decide

theorem «92누9012-1_rel_literal» : («92누9012-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «92누9012-1_rel_calibrated» : («92누9012-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «92누9012-1_price_literal» : («92누9012-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «92누9012-1_price_calibrated» : («92누9012-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «92누9012-1_literal» : literal «92누9012-1» = Verdict.deny := by decide
theorem «92누9012-1_calibrated» : calibrated «92누9012-1» = Verdict.deny := by decide

theorem «95누3589-1_rel_literal» : («95누3589-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «95누3589-1_rel_calibrated» : («95누3589-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «95누3589-1_literal_fails» : literal «95누3589-1» ≠ Verdict.noDeny := by decide
theorem «95누3589-1_calibrated» : calibrated «95누3589-1» = Verdict.noDeny := by decide

theorem «91누8555-1_rel_literal» : («91누8555-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «91누8555-1_rel_calibrated» : («91누8555-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «91누8555-1_literal_fails» : literal «91누8555-1» ≠ Verdict.noDeny := by decide
theorem «91누8555-1_calibrated» : calibrated «91누8555-1» = Verdict.noDeny := by decide

theorem «89누8095-1_rel_literal» : («89누8095-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «89누8095-1_rel_calibrated» : («89누8095-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «89누8095-1_literal_fails» : literal «89누8095-1» ≠ Verdict.noDeny := by decide
theorem «89누8095-1_calibrated» : calibrated «89누8095-1» = Verdict.noDeny := by decide

theorem «87누332-1_rel_literal» : («87누332-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «87누332-1_rel_calibrated» : («87누332-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «87누332-1_literal» : literal «87누332-1» = Verdict.deny := by decide
theorem «87누332-1_calibrated_fails» : calibrated «87누332-1» ≠ Verdict.deny := by decide

theorem «90누7432-1_rel_literal» : («90누7432-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «90누7432-1_rel_calibrated_fails» : («90누7432-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «90누7432-1_price_literal» : («90누7432-1».mp.bind MP.literal) = (some (.deviates (some true))) := by decide
theorem «90누7432-1_price_calibrated» : («90누7432-1».mp.bind MP.calibrated) = (some (.deviates (some true))) := by decide
theorem «90누7432-1_literal» : literal «90누7432-1» = Verdict.deny := by decide
theorem «90누7432-1_calibrated_fails» : calibrated «90누7432-1» ≠ Verdict.deny := by decide

theorem «2010구합26056-1_rel_literal» : («2010구합26056-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2010구합26056-1_rel_calibrated_fails» : («2010구합26056-1».rp.map RP.calibrated) ≠ some RP.Verdict.related := by decide
theorem «2010구합26056-1_literal_fails» : literal «2010구합26056-1» ≠ Verdict.noDeny := by decide
theorem «2010구합26056-1_calibrated» : calibrated «2010구합26056-1» = Verdict.noDeny := by decide

theorem «2001구419-1_rel_literal» : («2001구419-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2001구419-1_rel_calibrated» : («2001구419-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2001구419-1_price_literal» : («2001구419-1».mp.bind MP.literal) = (some (.amounts 0 2800000000 1)) := by decide
theorem «2001구419-1_price_calibrated» : («2001구419-1».mp.bind MP.calibrated) = (some (.amounts 0 2800000000 1)) := by decide
theorem «2001구419-1_literal» : literal «2001구419-1» = Verdict.deny := by decide
theorem «2001구419-1_calibrated» : calibrated «2001구419-1» = Verdict.deny := by decide

theorem «2000구4667-1_rel_literal» : («2000구4667-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2000구4667-1_rel_calibrated» : («2000구4667-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2000구4667-1_literal» : literal «2000구4667-1» = Verdict.deny := by decide
theorem «2000구4667-1_calibrated» : calibrated «2000구4667-1» = Verdict.deny := by decide

theorem «2000구4667-2_rel_literal» : («2000구4667-2».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «2000구4667-2_rel_calibrated» : («2000구4667-2».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «2000구4667-2_price_literal» : («2000구4667-2».mp.bind MP.literal) = (some (.amounts 13950000000 186000000 1)) := by decide
theorem «2000구4667-2_price_calibrated_fails» : («2000구4667-2».mp.bind MP.calibrated) ≠ (some (.amounts 13950000000 186000000 1)) := by decide
theorem «2000구4667-2_literal» : literal «2000구4667-2» = Verdict.deny := by decide
theorem «2000구4667-2_calibrated_fails» : calibrated «2000구4667-2» ≠ Verdict.deny := by decide

theorem «91누87-1_rel_literal» : («91누87-1».rp.map RP.literal) = some RP.Verdict.related := by decide
theorem «91누87-1_rel_calibrated» : («91누87-1».rp.map RP.calibrated) = some RP.Verdict.related := by decide
theorem «91누87-1_price_literal» : («91누87-1».mp.bind MP.literal) = (some (.deviates none)) := by decide
theorem «91누87-1_price_calibrated» : («91누87-1».mp.bind MP.calibrated) = (some (.deviates none)) := by decide
theorem «91누87-1_literal» : literal «91누87-1» = Verdict.deny := by decide
theorem «91누87-1_calibrated» : calibrated «91누87-1» = Verdict.deny := by decide

theorem «95누5301-1_price_literal_fails» : («95누5301-1».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «95누5301-1_price_calibrated» : («95누5301-1».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «95누5301-1_literal_fails» : literal «95누5301-1» ≠ Verdict.noDeny := by decide
theorem «95누5301-1_calibrated» : calibrated «95누5301-1» = Verdict.noDeny := by decide

theorem «95누5301-2_price_literal_fails» : («95누5301-2».mp.bind MP.literal) ≠ (some .withinMarket) := by decide
theorem «95누5301-2_price_calibrated» : («95누5301-2».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «95누5301-2_literal_fails» : literal «95누5301-2» ≠ Verdict.noDeny := by decide
theorem «95누5301-2_calibrated» : calibrated «95누5301-2» = Verdict.noDeny := by decide

theorem «95누5301-3_price_literal_fails» : («95누5301-3».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «95누5301-3_price_calibrated» : («95누5301-3».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «95누5301-3_literal_fails» : literal «95누5301-3» ≠ Verdict.noDeny := by decide
theorem «95누5301-3_calibrated» : calibrated «95누5301-3» = Verdict.noDeny := by decide

theorem «97누15821-1_price_literal» : («97누15821-1».mp.bind MP.literal) = (some (.amounts 67893000 16733000 1)) := by decide
theorem «97누15821-1_price_calibrated» : («97누15821-1».mp.bind MP.calibrated) = (some (.amounts 67893000 16733000 1)) := by decide
theorem «97누15821-1_literal» : literal «97누15821-1» = Verdict.deny := by decide
theorem «97누15821-1_calibrated» : calibrated «97누15821-1» = Verdict.deny := by decide

theorem «2008구합41335-1_price_literal» : («2008구합41335-1».mp.bind MP.literal) = (some (.amounts 9417485000 7553837500 1)) := by decide
theorem «2008구합41335-1_price_calibrated» : («2008구합41335-1».mp.bind MP.calibrated) = (some (.amounts 9417485000 7553837500 1)) := by decide
theorem «2008구합41335-1_literal» : literal «2008구합41335-1» = Verdict.deny := by decide
theorem «2008구합41335-1_calibrated» : calibrated «2008구합41335-1» = Verdict.deny := by decide

theorem «90누1014-2_price_literal_fails» : («90누1014-2».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «90누1014-2_price_calibrated» : («90누1014-2».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «90누1014-2_literal_fails» : literal «90누1014-2» ≠ Verdict.noDeny := by decide
theorem «90누1014-2_calibrated» : calibrated «90누1014-2» = Verdict.noDeny := by decide

theorem «91누13205-1_price_literal» : («91누13205-1».mp.bind MP.literal) = (some .withinMarket) := by decide
theorem «91누13205-1_price_calibrated» : («91누13205-1».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «91누13205-1_literal» : literal «91누13205-1» = Verdict.noDeny := by decide
theorem «91누13205-1_calibrated» : calibrated «91누13205-1» = Verdict.noDeny := by decide

theorem «95누8751-1_price_literal» : («95누8751-1».mp.bind MP.literal) = (some (.amounts 841500000 700000000 1)) := by decide
theorem «95누8751-1_price_calibrated» : («95누8751-1».mp.bind MP.calibrated) = (some (.amounts 841500000 700000000 1)) := by decide
theorem «95누8751-1_literal_fails» : literal «95누8751-1» ≠ Verdict.noDeny := by decide
theorem «95누8751-1_calibrated» : calibrated «95누8751-1» = Verdict.noDeny := by decide

theorem «97누195-1_price_literal_fails» : («97누195-1».mp.bind MP.literal) ≠ (some .withinMarket) := by decide
theorem «97누195-1_price_calibrated» : («97누195-1».mp.bind MP.calibrated) = (some .withinMarket) := by decide
theorem «97누195-1_literal_fails» : literal «97누195-1» ≠ Verdict.noDeny := by decide
theorem «97누195-1_calibrated» : calibrated «97누195-1» = Verdict.noDeny := by decide

theorem «2022두42020-4_price_literal_fails» : («2022두42020-4».mp.bind MP.literal) ≠ (some .notProven) := by decide
theorem «2022두42020-4_price_calibrated» : («2022두42020-4».mp.bind MP.calibrated) = (some .notProven) := by decide
theorem «2022두42020-4_literal_fails» : literal «2022두42020-4» ≠ Verdict.noDeny := by decide
theorem «2022두42020-4_calibrated» : calibrated «2022두42020-4» = Verdict.noDeny := by decide

end Holdout
end VJK.CIT52.Full
