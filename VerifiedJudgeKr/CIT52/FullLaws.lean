import VerifiedJudgeKr.CIT52.Full

/-!
# 제87조·제89조 법리

사실관계 전체에 대한 성질과, 조문 버전에 따라 답이 갈리는 예를 theorem으로 둔다.
-/

namespace VJK.CIT52

/-! ## 특수관계인(제87조) -/

namespace RP

/-- 회사정리절차 개시·파산선고는 특수관계 판단을 바꾸지 않는다(2007두15872). -/
theorem insolvency_irrelevant (f : Facts) (b : Bool) :
    calibrated { f with insolvency := b } = calibrated f := rfl

theorem narrow_aux (a b c : Option Bool) :
    toVerdict (or2 a (and2 b c)) = .related → toVerdict (or2 a b) = .related := by
  rcases a with _ | (_ | _) <;> rcases b with _ | (_ | _) <;> rcases c with _ | (_ | _) <;> decide

/-- 보정은 범위를 좁힐 뿐이다: 보정 규칙이 특수관계인으로 보면 문언 규칙도 그렇게 본다. -/
theorem calibrated_narrows_literal (f : Facts) (h : calibrated f = .related) :
    literal f = .related :=
  narrow_aux _ _ _ h

theorem taxpayer_aux (a b : Option Bool) (h : a = some true) : toVerdict (or2 a b) = .related := by
  subst h; rcases b with _ | (_ | _) <;> decide

/-- 납세의무자 법인 기준으로 각 호에 해당하면 버전·방향과 관계없이 특수관계인이다. -/
theorem taxpayer_side_suffices (f : Facts) (h : taxpayerSide f = some true) :
    calibrated f = .related ∧ literal f = .related :=
  ⟨taxpayer_aux _ _ h, taxpayer_aux _ _ h⟩

/-- 100% 자회사와의 거래. 납세의무자가 상대방의 주주일 뿐이다. -/
def whollyOwned (fy act : Date) : Facts :=
  { fyStart := some fy, actDate := some act,
    fromTaxpayer := [.investee (some 0) 1000],
    fromCounterparty := [.shareholder { permille := some 1000 }] }

/-- 2011 사업연도: 문언 규칙은 특수관계인으로 보지만 보정 규칙은 아니다(2011두1832). -/
theorem whollyOwned_2011 :
    literal (whollyOwned 20110101 20110601) = .related ∧
    calibrated (whollyOwned 20110101 20110601) = .notRelated := by decide

/-- 2012. 1. 1. 이후 개시 사업연도, 2012. 2. 2. 전 거래: 쌍방관계 규정으로 특수관계인이다.
납세의무자 기준으로는 아직 아니다(제4호 개정 전). -/
theorem whollyOwned_2012_jan :
    calibrated (whollyOwned 20120101 20120115) = .related ∧
    relation (whollyOwned 20120101 20120115) = some .counterpartySideOnly := by decide

/-- 2012. 2. 2. 이후 거래: 납세의무자 기준으로도 특수관계인이다(제4호 지배적 영향력, 30% 이상 출자). -/
theorem whollyOwned_2012_feb :
    relation (whollyOwned 20120101 20120202) = some .taxpayerSide := by decide

/-- 판례 표기가 "대통령령 제23589호로 개정되기 전의 것"이면 거래일이 그 뒤여도 개정 전 내용으로 본다. -/
theorem whollyOwned_explicit_citation :
    calibrated { whollyOwned 20120101 20120301 with citation := { decreeBefore := some 23589 } }
      = .notRelated := by decide

/-- 제6호: 법인에 40%를 출자한 법인에 40%를 출자한 자. 50% 기준에서는 아니고 30% 기준에서는 맞다. -/
def tier40 (act : Date) : Facts :=
  { fyStart := some 20120101, actDate := some act, fromTaxpayer := [.upperTier (some 400) (some 400)] }

theorem tier40_before : relation (tier40 20120201) = some .none := by decide
theorem tier40_after : relation (tier40 20120202) = some .taxpayerSide := by decide

/-- 제7호: 같은 기업집단의 계열회사. 대규모기업집단인지는 모른다. -/
def affiliate (fy act : Date) : Facts :=
  { fyStart := some fy, actDate := some act, fromTaxpayer := [.groupAffiliate] }

/-- 구 제46조 제1항에는 기업집단 호가 없다. -/
theorem affiliate_old46 : calibrated (affiliate 19980101 19980601) = .notRelated := by decide

/-- 1999~2001 사업연도: 대규모기업집단이어야 하므로 판단할 수 없다. -/
theorem affiliate_2001 : calibrated (affiliate 20010101 20010601) = .undetermined := by decide

/-- 2002. 1. 1. 이후 개시 사업연도: 기업집단이면 된다. -/
theorem affiliate_2002 : calibrated (affiliate 20020101 20020601) = .related := by decide

/-- 비상장법인의 0.5% 주주. -/
def halfPercent (fy : Date) : Facts :=
  { fyStart := some fy, actDate := some (fy + 500),
    fromTaxpayer := [.shareholder { permille := some 5 }] }

/-- 2002 사업연도: 소액주주는 상장·협회등록법인 주주만이므로 특수관계인이다. -/
theorem halfPercent_2002 : calibrated (halfPercent 20020101) = .related := by decide

/-- 2003. 1. 1. 이후 개시 사업연도: 비상장법인의 1% 미만 주주도 소액주주라 특수관계인이 아니다. -/
theorem halfPercent_2003 : calibrated (halfPercent 20030101) = .notRelated := by decide

/-- 지배주주와 특수관계에 있으면 1% 미만이어도 소액주주가 아니다. -/
theorem halfPercent_tied :
    calibrated { fyStart := some 20030101, actDate := some 20030601,
                 fromTaxpayer := [.shareholder { permille := some 5, tiedToController := true }] }
      = .related := by decide

/-- 경영에 사실상 영향력을 행사하는 자(제1호)는 구 제46조 제1항에 없었다. -/
theorem controller_old_vs_new :
    calibrated { actDate := some 19981231, fromTaxpayer := [.controller] } = .notRelated ∧
    calibrated { actDate := some 19990101, fromTaxpayer := [.controller] } = .related := by decide

/-- 거래일도 사업연도도 모르지만 어느 버전에서나 답이 같으면 판단한다(임원·사용인). -/
theorem officer_any_version : calibrated { fromTaxpayer := [.officerOrEmployee] } = .related := by decide

end RP

/-! ## 시가(제89조) -/

namespace MP

/-- 제89조의 방법이 아닌 독자적 산정은 시가 증명이 아니다(2014두40517, 2013두10335). -/
theorem asserted_not_proven (f : Facts) (h : f.basis = .asserted) :
    calibrated f = some .notProven := by
  simp [calibrated, finding, h]

/-- 문언 규칙은 같은 경우에 과세관청 주장대로 괴리를 인정한다. -/
theorem asserted_literal (f : Facts) (h : f.basis = .asserted) :
    literal f = some (.deviates none) := by
  simp [literal, finding, h]

/-- 보정은 제3항 단서의 범위를 넓힐 뿐이다: 문언으로 단서에 들면 보정 규칙으로도 든다. -/
theorem overdraftAgreed_widens (l : Loan) (h : overdraftAgreed false l = true) :
    overdraftAgreed true l = true := by
  simp [overdraftAgreed] at h ⊢
  exact ⟨h.1, Nat.le_of_eq h.2.symm⟩

/-- 상장주식을 거래소에서 종가 10,000원인 날 9,000원에 양도. -/
def listedSale (act : Date) : Facts :=
  { actDate := some act, fyStart := some (act / 10000 * 10000 + 101), kind := .underpricedTransfer,
    price := some 9000,
    basis := .goods { asset := .listedShare, listedClose := some (.amt 10000),
                      supplementary := some (.amt 9500) } }

/-- 2007. 2. 27. 거래: 문언에는 최종시세가액 규정이 없어 보충적 평가액(9,500원)으로 간다.
보정 규칙은 종가를 시가로 본다(2001두6715). -/
theorem listedSale_before :
    literal (listedSale 20070227) = some (.amounts 9500 9000 1) ∧
    calibrated (listedSale 20070227) = some (.amounts 10000 9000 1) := by decide

/-- 2007. 2. 28. 거래: 문언으로도 종가가 시가다. -/
theorem listedSale_after : literal (listedSale 20070228) = some (.amounts 10000 9000 1) := by decide

/-- 2021. 2. 17. 이후 장외에서 경영권과 함께 거래하면 종가에 20%를 더한다. -/
theorem listedSale_control_premium :
    literal { listedSale 20210301 with
              basis := .goods { asset := .listedShare, listedClose := some (.amt 10000),
                                venue := .offExchange, dealWithControl := true } }
      = some (.amounts 12000 9000 1) := by decide

/-- 상장주식에 감정가액만 있는 경우. -/
def listedAppraisal (fy : Date) : Facts :=
  { fyStart := some fy, actDate := some (fy + 500), kind := .overpricedPurchase, price := some 12000,
    basis := .goods { asset := .listedShare, appraisals := [.amt 10000], supplementary := some (.amt 11000) } }

/-- 2003 사업연도: 상장주식은 감정가액을 쓸 수 있다(비상장주식만 제외). -/
theorem listedAppraisal_2003 : literal (listedAppraisal 20030101) = some (.amounts 10000 12000 1) := by
  decide

/-- 2004. 1. 1. 이후 개시 사업연도: 주식은 감정가액을 쓰지 못하고 보충적 평가로 간다. -/
theorem listedAppraisal_2004 : literal (listedAppraisal 20040101) = some (.amounts 11000 12000 1) := by
  decide

/-- 토지에 감정가액이 둘(10억 원, 12억 원)이고 9억 원에 양도. -/
def twoAppraisals (act : Date) : Facts :=
  { fyStart := some 20050101, actDate := some act, kind := .underpricedTransfer, price := some 900000000,
    basis := .goods { appraisals := [.amt 1000000000, .amt 1200000000] } }

/-- 2005. 2. 18. 거래: 감정가액이 둘일 때의 규정이 없어 판단하지 않는다. -/
theorem twoAppraisals_before : calibrated (twoAppraisals 20050218) = none := by decide

/-- 2005. 2. 19. 이후 거래: 평균액(11억 원)이 시가다. -/
theorem twoAppraisals_after :
    calibrated (twoAppraisals 20050219) = some (.amounts 1100000000 900000000 1) := by decide

/-- 경영권 프리미엄이 든 비교가격만 있으면 시가 증명이 없다(2001두9394).
문제된 거래도 경영권 이전을 수반하면 비교할 수 있다(2003두13267). -/
theorem control_premium_comparable :
    let ev : Evidence := { asset := .unlistedShare, comparables := [{ ref := .dev, controlPremium := true }] }
    calibrated { actDate := some 20100101, kind := .underpricedTransfer, basis := .goods ev }
      = some .notProven ∧
    calibrated { actDate := some 20100101, kind := .underpricedTransfer,
                 basis := .goods { ev with dealWithControl := true } }
      = some (.deviates none) := by decide

/-- 비교가격이 100과 120이고 105에 양도: 낮은 쪽보다 높으므로 시가 범위 안이다. -/
theorem range_within :
    calibrated { actDate := some 20100101, kind := .underpricedTransfer, price := some 105,
                 basis := .goods { comparables := [{ ref := .amt 120 }, { ref := .amt 100 }] } }
      = some .withinMarket := by decide

/-- 95에 양도했으면 가장 가까운 비교가격(100)을 시가로 차액을 낸다. -/
theorem range_below :
    calibrated { actDate := some 20100101, kind := .underpricedTransfer, price := some 95,
                 basis := .goods { comparables := [{ ref := .amt 120 }, { ref := .amt 100 }] } }
      = some (.amounts 100 95 1) := by decide

/-- 연 4%로 대여. 당좌대출이자율 9%, 가중평균차입이자율 5%. -/
def loan4 (fy act : Date) (l : Loan := { agreed := 400, overdraft := 900, weightedAvg := some 500 }) :
    Facts :=
  { fyStart := some fy, actDate := some act, kind := .underpricedLending, basis := .loan l }

/-- 금액 없는 괴리 인정. 이자율 차이가 시가의 5% 이상이면 제88조 제3항 기준 충족으로 적는다. -/
theorem loan_2006 : calibrated (loan4 20060101 20060601) = some (.deviates (some true)) := by decide

/-- 2007. 2. 28. 이후 대여: 가중평균차입이자율(5%)이 시가다. 연 5%로 약정했으면 시가 범위 안이다. -/
theorem loan_2007 :
    calibrated (loan4 20070101 20070301 { agreed := 500, overdraft := 900, weightedAvg := some 500 })
      = some .withinMarket ∧
    calibrated (loan4 20070101 20070227 { agreed := 500, overdraft := 900, weightedAvg := some 500 })
      = some (.deviates (some true)) := by decide

/-- 2009 사업연도(2009. 2. 4. 이후 신고): 선택하지 않으면 당좌대출이자율이 시가다. -/
theorem loan_2009 :
    calibrated (loan4 20090101 20090601 { agreed := 500, overdraft := 900, weightedAvg := some 500 })
      = some (.deviates (some true)) ∧
    calibrated (loan4 20090101 20090601
        { agreed := 500, overdraft := 900, weightedAvg := some 500, electedWeighted := true })
      = some .withinMarket := by decide

/-- 2011 사업연도부터: 가중평균차입이자율이 원칙이고, 선택하면 당좌대출이자율이다. -/
theorem loan_2011 :
    calibrated (loan4 20110101 20110601 { agreed := 500, overdraft := 900, weightedAvg := some 500 })
      = some .withinMarket ∧
    calibrated (loan4 20110101 20110601
        { agreed := 500, overdraft := 900, weightedAvg := some 500, electedOverdraft := true })
      = some (.deviates (some true)) := by decide

/-- 원금을 알면 연 이자액으로 차액을 낸다: 원금 100억 원, 시가 9%, 약정 4%. -/
theorem loan_principal :
    calibrated (loan4 20060101 20060601 { agreed := 400, overdraft := 900, principal := some 10000000000 })
      = some (.amounts 900000000 400000000 1) := by decide

/-- 제4항 제1호: 시가 20억 원 건물을 보증금 2억 원에 제공, 정기예금이자율 4%.
(20억 × 50% − 2억) × 4% = 3,200만 원. -/
theorem rent_example : rentByDeposit 2000000000 200000000 400 = 32000000 := by decide

/-- 2000 사업연도까지는 감가상각비·유지관리비 합계(5,000만 원)와 비교해 큰 금액이다. -/
theorem rent_cost_rule :
    rentMarket true 2000000000 200000000 400 50000000 = 50000000 ∧
    rentMarket false 2000000000 200000000 400 50000000 = 32000000 := by decide

theorem rent_cost_rule_version :
    rentCostRuleInForce {} (some 20000101) = some true ∧
    rentCostRuleInForce {} (some 20010101) = some false := by decide

/-- 제4항 제2호: 원가 8,000만 원 용역, 유사 용역거래의 매출액 1억 원·원가 8,000만 원.
2001 사업연도까지 수익률은 매출액 기준 20%(시가 9,600만 원), 2002년부터 원가 기준 25%(시가 1억 원). -/
theorem service_margin :
    serviceMarket false 80000000 100000000 80000000 = 96000000 ∧
    serviceMarket true 80000000 100000000 80000000 = 100000000 := by decide

/-- 제5항: 시가 45,100원 주식 175,000주를 56,300원에 매입하면 19억 6,000만 원을 익금에 산입한다. -/
theorem inclusion_example : inclusion .above 45100 56300 175000 = 1960000000 := by decide

end MP

/-! ## 연결 -/

namespace Full

/-- 제87조·제89조 사실이 없으면 기존 규칙과 같다. -/
theorem no_modules (b : CIT52.Facts) :
    calibrated { base := b } = CIT52.calibrated b ∧ literal { base := b } = CIT52.literal b :=
  ⟨rfl, rfl⟩

/-- 제87조·제89조 판단을 하나라도 할 수 없으면 결론을 유보한다. -/
theorem undetermined_when_underived (f : Facts) (h : derive true f = none) :
    calibrated f = .undetermined := by
  simp [calibrated, h]

/-- 시가 100억 원 자산을 99억 원에 100% 자회사에 양도. 제88조 제3항 기준(3억 원·5%)에 못 미친다. -/
def subsidiarySale (fy act : Date) : Facts :=
  { base := { fyStart := some fy, actDate := some act, kind := .underpricedTransfer },
    rp := some (RP.whollyOwned fy act),
    mp := some { fyStart := some fy, actDate := some act, kind := .underpricedTransfer,
                 price := some 9900000000,
                 basis := .goods { comparables := [{ ref := .amt 10000000000 }] } } }

/-- 2006년 거래: 특수관계가 상대방 기준뿐이라 부인하지 않는다. -/
theorem subsidiarySale_2006 : calibrated (subsidiarySale 20060101 20060601) = .noDeny := by decide

/-- 2012. 2. 2. 이후 거래: 특수관계인이지만 차액 기준 미달로 부인하지 않는다. -/
theorem subsidiarySale_2012 : calibrated (subsidiarySale 20120101 20120601) = .noDeny := by decide

/-- 같은 거래를 90억 원에 했으면(차액 10%) 부인한다. -/
theorem subsidiarySale_2012_big :
    calibrated { subsidiarySale 20120101 20120601 with
      mp := some { fyStart := some 20120101, actDate := some 20120601, kind := .underpricedTransfer,
                   price := some 9000000000,
                   basis := .goods { comparables := [{ ref := .amt 10000000000 }] } } } = .deny := by
  decide

end Full

end VJK.CIT52
