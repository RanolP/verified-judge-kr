import VerifiedJudgeKr.Civil.Guarantee.Rules

/-!
# guar428 규칙의 경계 시험과 반례

날짜 경계 양쪽과, 요건 하나가 빠지면 결론이 나오지 않는 세계를 보인다. 판결의 사실이 아니다.
-/

namespace VJK.Civil.Guarantee.Checks

/-- 방식을 갖춘 계약(보증인이 직접 서명). -/
def signed : World := { World.base with writing := true, expresses := True, signMark := .self }

/-! ## 시행일 경계 -/

-- 특별법: 2008. 9. 21. 계약에는 적용되지 않고 9. 22. 계약부터 적용된다.
example : ¬ SpecialRegime { World.base with madeOn := 20080921 } := not_special_of_before _ (by decide) rfl
example : SpecialRegime { World.base with madeOn := 20080922 } := by
  simp [SpecialRegime, FromDate, Excluded, World.base, specialFrom]
-- 민법 제428조의2: 2016. 2. 3. 계약에는 적용되지 않고 2. 4. 계약부터 적용된다.
example : ¬ CivilRegime { World.base with madeOn := 20160203 } := not_civil_of_before _ (by decide) rfl
example : CivilRegime { World.base with madeOn := 20160204 } := by simp [CivilRegime, FromDate, World.base, civilFrom]
-- 체결일만으로는 적용되지 않는다고 할 수 없다. 시행 후 갱신했으면 적용된다.
example : CivilRegime { World.base with madeOn := 20150101, renewed := true, renewedOn := 20160204 } := by
  simp [CivilRegime, FromDate, World.base, civilFrom]
-- 그 사이의 계약은 옛 특별법 제3조로 무효가 되고, 기업의 이사가 한 보증은 무효가 되지 않는다.
example : FormVoid { World.base with madeOn := 20160203 } := by
  simp [FormVoid, FormRegime, FormMet, ElectronicWriting, CivilRegime, FromDate, SpecialRegime, Excluded, World.base, civilFrom, specialFrom]
example : ¬ FormVoid { World.base with madeOn := 20160203, debtorEnterprise := true, officer := true } := by
  simp [FormVoid, FormRegime, CivilRegime, FromDate, SpecialRegime, Excluded, World.base, civilFrom]
-- 시행 후에는 이사가 한 보증도 서면이 없으면 무효다.
example : FormVoid { World.base with madeOn := 20160204, debtorEnterprise := true, officer := true } := by
  simp [FormVoid, FormRegime, FormMet, ElectronicWriting, CivilRegime, FromDate, World.base, civilFrom]
-- 특별법 시행 전에는 서면이 없어도 무효가 아니다.
example : ¬ FormVoid { World.base with madeOn := 20080921 } := by
  simp [FormVoid, FormRegime, CivilRegime, FromDate, SpecialRegime, World.base, civilFrom, specialFrom]

/-! ## 방식 -/

example : ¬ FormVoid signed := not_formVoid_of_met _ (by simp [FormMet, ElectronicWriting, Signed, signed, World.base])
-- 남이 대신 쓴 서명은 서명이 아니다.
example : FormVoid { signed with signMark := .other } := by
  simp [FormVoid, FormRegime, FormMet, ElectronicWriting, Signed, Sealed, CivilRegime, FromDate, signed, World.base, civilFrom]
-- 권한 있는 사람이 대행한 기명날인은 된다. 권한이 없으면 안 된다.
example : ¬ FormVoid { signed with signMark := .absent, sealMark := .other, sealAuthorized := True } :=
  not_formVoid_of_met _ (by simp [FormMet, Sealed, ElectronicWriting, signed, World.base])
example : FormVoid { signed with signMark := .absent, sealMark := .other } := by
  simp [FormVoid, FormRegime, FormMet, ElectronicWriting, Signed, Sealed, CivilRegime, FromDate, signed, World.base, civilFrom]
-- 전자문서만 있으면 민법 시행 뒤에는 효력이 없다. 영업으로 작성한 전자문서는 서면으로 본다.
def eDoc : World := { signed with writing := false, electronic := true }
example : FormVoid eDoc := by
  simp [FormVoid, FormRegime, FormMet, ElectronicWriting, CivilRegime, FromDate, eDoc, signed, World.base, civilFrom]
example : ¬ FormVoid { eDoc with eBusiness := True, eSigned := True } := not_formVoid_of_met _ (by
  simp [FormMet, ElectronicWriting, Signed, CivilRegime, FromDate, eDoc, signed, World.base, civilFrom])
-- 종이 서면에 서명했으면 전자문서가 더 있어도 무효가 아니다.
example : ¬ FormVoid { signed with electronic := true } := not_formVoid_of_met _ (by
  simp [FormMet, ElectronicWriting, Signed, signed, World.base])
-- 2016. 2. 4. 전의 전자문서는 유효도 무효도 정하지 않는다.
example : ¬ ∀ w : World, w.madeOn = 20150101 → w.electronic = true → SpecialRegime w → FormVoid w := fun h =>
  (h { eDoc with madeOn := 20150101, electronicOkBefore2016 := True, eSigned := True } rfl rfl
    (by simp [SpecialRegime, FromDate, Excluded, eDoc, signed, World.base, specialFrom])).2
    (by simp [FormMet, ElectronicWriting, Signed, CivilRegime, FromDate, eDoc, signed, World.base, civilFrom])
-- 서명만 알고 나머지를 모르면 유효도 무효도 나오지 않는다.
example : ¬ ∀ w : World, w.signMark = .self → FormVoid w := fun h =>
  h signed rfl |>.2 (by simp [FormMet, Signed, ElectronicWriting, signed, World.base])
example : ¬ ∀ w : World, w.signMark = .self → ¬ FormVoid w := fun h =>
  h { World.base with signMark := .self } rfl (by
    simp [FormVoid, FormRegime, FormMet, ElectronicWriting, CivilRegime, FromDate, World.base, civilFrom])

/-! ## 최고액 -/

example : CapVoid { World.base with openEnded := True } := by
  simp [CapVoid, CapSpecified, CivilRegime, FromDate, World.base, civilFrom]
-- 근보증이 아니면 최고액이 없어도 제428조의3으로 무효가 되지 않는다.
example : ¬ CapVoid World.base := by simp [CapVoid, World.base]
-- 근보증이면 원본 금액만 적힌 것으로 제4조를 채우지 못한다.
example : ¬ Article4Met { World.base with openEnded := True, principalStated := true, fixedDebt := False } := by
  simp [Article4Met, FixedDebt, CapSpecified, World.base]

/-! ## 보증기간 3년 -/

def y2013 : World := { World.base with madeOn := 20130510 }
example : ¬ AfterPeriod { y2013 with debtArose := 20160510 } := by
  simp [AfterPeriod, presumedEnd, yearsEnd, leap, Date.year, presumedYears, y2013, World.base]
example : AfterPeriod { y2013 with debtArose := 20160511 } := by
  simp [AfterPeriod, Presumed, SpecialRegime, FromDate, Excluded, presumedEnd, yearsEnd, leap, Date.year, presumedYears, y2013, World.base, specialFrom]
-- 평년 2월 28일에 체결하고 말일의 해가 윤년이면 2월 29일까지다.
example : ¬ AfterPeriod { y2013 with madeOn := 20130228, debtArose := 20160229 } := by
  simp [AfterPeriod, presumedEnd, yearsEnd, leap, Date.year, presumedYears, y2013, World.base]
example : AfterPeriod { y2013 with madeOn := 20130228, debtArose := 20160301 } := by
  simp [AfterPeriod, Presumed, SpecialRegime, FromDate, Excluded, presumedEnd, yearsEnd, leap, Date.year,
    presumedYears, y2013, World.base, specialFrom]
-- 윤년 2월 29일에 체결하면 3년 뒤 2월 28일까지다.
example : ¬ AfterPeriod { y2013 with madeOn := 20120229, debtArose := 20150228 } := by
  simp [AfterPeriod, presumedEnd, yearsEnd, leap, Date.year, presumedYears, y2013, World.base]
example : AfterPeriod { y2013 with madeOn := 20120229, debtArose := 20150301 } := by
  simp [AfterPeriod, Presumed, SpecialRegime, FromDate, Excluded, presumedEnd, yearsEnd, leap, Date.year, presumedYears, y2013, World.base, specialFrom]
-- 특별법이 적용되지 않는 보증인에게는 3년이 간주되지 않는다.
example : ¬ AfterPeriod { y2013 with debtArose := 20200101, debtorEnterprise := true, officer := true } := by
  simp [AfterPeriod, Presumed, SpecialRegime, FromDate, Excluded, y2013, World.base]
-- 2010. 6. 25. 전에 갱신했으면 기간 안인지 뒤인지 정하지 않는다.
example : ¬ ∀ w : World, w.renewed = true → w.renewedOn = 20100624 → w.periodAgreed = false → ¬ AfterPeriod w :=
  fun h => h { y2013 with madeOn := 20081001, renewed := true, renewedOn := 20100624, overAfterOldRenewal := True }
    rfl rfl rfl (by simp [AfterPeriod, SpecialRegime, FromDate, Excluded, y2013, World.base, specialFrom, reliefFrom])
-- 갱신하면 처음의 기간을 따른다.
example : AfterPeriod { y2013 with renewed := true, renewedOn := 20130510, firstYears := 1, debtArose := 20140511 } := by
  simp [AfterPeriod, Presumed, SpecialRegime, FromDate, Excluded, presumedEnd, yearsEnd, leap, Date.year, presumedYears, y2013, World.base,
    specialFrom, reliefFrom]

/-! ## 통지의무 -/

def late : World := { World.base with madeOn := 20130510, arrearsMonths := 3, loss := True, breachOn := 20140101 }
example : Relieved late := by
  simp [Relieved, SpecialBreach, SpecialRegime, FromDate, Excluded, late, World.base, specialFrom, reliefFrom]
-- 2개월 연체는 금융기관일 때만 통지의무가 생긴다.
example : ¬ Relieved { late with arrearsMonths := 2 } := by
  simp [Relieved, SpecialBreach, late, World.base]
example : Relieved { late with arrearsMonths := 1, bank := true } := by
  simp [Relieved, SpecialBreach, SpecialRegime, FromDate, Excluded, late, World.base, specialFrom, reliefFrom]
-- 2010. 6. 25. 전의 위반에는 면책이 없다. 손해가 없어도 면책이 없다.
example : ¬ Relieved { late with breachOn := 20100624 } := by simp [Relieved, reliefFrom]
example : ¬ Relieved { late with loss := False } := by simp [Relieved]
-- 2016. 2. 4. 전의 계약에는 민법 제436조의2가 적용되지 않는다.
example : ¬ MayReduce late := by simp [MayReduce, CivilBreach, CivilRegime, FromDate, late, World.base, civilFrom]
example : MayReduce { late with madeOn := 20160204 } := by
  simp [MayReduce, CivilBreach, CivilRegime, FromDate, late, World.base, civilFrom]

/-! ## 부종성 -/

example : Reduced { World.base with principal := 50, burden := 100 } := by
  simp [Reduced, PlanException, World.base]
-- 같은 액이면 줄지 않는다.
example : ¬ Reduced { World.base with principal := 100, burden := 100 } := by
  simp [Reduced, PlanException, World.base]
-- 회생계획의 감면은 보증채무에 미치지 않지만 변제된 만큼은 줄어든다.
example : ¬ Reduced { World.base with cut := .plan, principal := 50, uncutPrincipal := 100, burden := 100 } := by
  simp [Reduced, PlanException, World.base]
example : Reduced { World.base with cut := .plan, principal := 50, uncutPrincipal := 80, burden := 100 } := by
  simp [Reduced, PlanException, World.base]
-- 기금 특칙은 2013. 5. 28.부터 인가된 회생계획에만 미치고, 정리계획에는 미치지 않는다.
def fund : World := { World.base with cut := .plan, nationalFund := true, fundReduction := True }
example : CutReaches { fund with planOn := 20130528 } := by simp [CutReaches, PlanException, fund, World.base, fundFrom]
example : ¬ CutReaches { fund with planOn := 20130527 } := by simp [CutReaches, PlanException, fund, World.base, fundFrom]
-- 기금 특칙은 같은 비율로 줄인다: 남은 주채무가 일부보증의 부담과 같거나 많아도 보증채무가 줄어든다.
example : Reduced { fund with principal := 50, uncutPrincipal := 100, burden := 50 } := by
  simp [Reduced, PlanException, fund, World.base, fundFrom]
example : Reduced { fund with principal := 100, uncutPrincipal := 300, burden := 100 } := by
  simp [Reduced, PlanException, fund, World.base, fundFrom]
-- 계획으로 줄지 않았으면 기금이 채권자여도 줄지 않는다.
example : ¬ Reduced { fund with principal := 100, uncutPrincipal := 100, burden := 100 } := by
  simp [Reduced, PlanException, fund, World.base, fundFrom]
example : ¬ CutReaches { fund with cut := .reorgPlan } := not_cutReaches_of_reorg _ rfl
-- 보증인이 원래의 채무 전액을 책임지기로 했으면 합의의 감면은 미치지 않지만, 변제로 줄어든 것은 미친다.
example : ¬ CutReaches { World.base with cut := .agreement, fullPromise := some true } ∧
    CutReaches { World.base with cut := .satisfied, fullPromise := some true } := by simp [CutReaches, PlanException, World.base]
-- 보증인에 대한 판결이 선고되기 전에 생긴 감면은 확정판결 뒤에 주장하지 못한다.
example : ¬ CutAfterJudgment { World.base with guarantorJudgedOn := some 20021002, cutOn := some 20021001 } := by
  simp [CutAfterJudgment]
-- 액만 알고 변제기를 모르면 확정채무인지 정해지지 않는다.
example : ¬ FixedDebt { World.base with debtAmount := some 100 } := by simp [FixedDebt, World.base]

/-! ## 2027-01에 더한 규칙 -/

-- 출자전환: 시가가 갈음하기로 한 액보다 크면 그 액까지만 변제로 본다. 신주나 시가가 없으면 공제가 없다.
example : equityPaid { World.base with equity := [(227, 170805853), (80, 60705206)], equityPrice := 5000 } = 1535000 := by decide
example : equityPaid { World.base with equity := [(10, 30)], equityPrice := 5 } = 30 := by decide
example : ¬ EquityDeducts { World.base with equity := [(10, 30)], equityPrice := 0 } := by unfold EquityDeducts; decide
example : ¬ EquityDeducts World.base := by simp [EquityDeducts, equityPaid, World.base]
-- 실권: 기금 특칙이 미치는 경우가 아니면 보증채무에 미치지 않는다. 특칙이 미치면 부정은 서지 않는다.
example : ¬ ForfeitureReaches { World.base with forfeitedOn := some 20200101 } := by simp [ForfeitureReaches, World.base]
example : ForfeitureReaches { World.base with forfeitedOn := some 20130528, nationalFund := true, fundReduction := True } := by
  simp [ForfeitureReaches, fundFrom]
example : ¬ ForfeitureReaches { World.base with forfeitedOn := some 20130527, nationalFund := true, fundReduction := True } := by
  simp [ForfeitureReaches, fundFrom]
-- 절차 종결 뒤의 합의: 이미 면제된 부분이 아니면 미친다.
example : LaterCutReaches { World.base with settledAfter := true } := by simp [LaterCutReaches, World.base]
example : ¬ LaterCutReaches { World.base with settledAfter := true, exemptedByPlan := true } := by simp [LaterCutReaches]
-- 보증인의 회생계획: 인가 전의 변제만 있으면 이 법리가 아니다.
example : ¬ GuarantorPlanCapped { World.base with guarantorPlanOn := some 20150122, debtPaidFrom := some 20150121 } := by
  simp [GuarantorPlanCapped]
-- 기판력: 보증인이 당사자였으면 부정이 서지 않는다.
example : RulingBinds { World.base with ruling := some .withGuarantor } := rfl
-- 이행기 연장: 동의 약정이 있으면 확정채무라도 부정이 서지 않는다. 확정채무가 아니면 규칙이 정하지 않는다.
example : ExtensionDischarges { World.base with maturityExtended := true, extensionNeedsConsent := true, fixedDebt := True } := by
  simp [ExtensionDischarges]
example : ¬ ∀ w : World, w.extensionNeedsConsent = false → ¬ ExtensionDischarges w := fun h =>
  h { World.base with maturityExtended := true, extensionRelieves := True } rfl ⟨rfl, Or.inr ⟨by simp [FixedDebt, World.base], trivial⟩⟩
-- 연장된 이행기: 보증기간 말일까지면 기간 안이다. 그런 약정이 없으면 이 법리가 아니다.
example : ¬ ExtendedDueOutside { World.base with mutualGuarantee := true, periodAgreed := true, accidentInPeriod := true, periodEnd := 19980118, dueExtendedTo := some 19980118 } := by simp [ExtendedDueOutside]
example : ¬ ExtendedDueOutside { World.base with mutualGuarantee := true, periodAgreed := true, periodEnd := 19980118, dueExtendedTo := some 19980520 } := by simp [ExtendedDueOutside, World.base]

end VJK.Civil.Guarantee.Checks
