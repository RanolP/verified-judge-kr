import VerifiedJudgeKr.Labor.WageSettlement.Rules

/-!
# 대법원 2011-05-26 선고 2009도2357 (근로기준법위반)

원문: precedent-kr `형사/대법원/대법원_2011-05-26_2009도2357.md` (sha256 `2144e2b3e54dd575…`).
원심: 수원지방법원 2009-02-10 선고 2008노4285, precedent-kr `형사/하급심/수원지방법원_2009-02-10_2008노4285.md` (sha256 `6babdfd8f84527b9…`).
문장 대장: `docs/wage36/ledger/2009도2357.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.WageSettlement.Cases.C2009Do2357

namespace I1

/-!
## 쟁점 2009도2357-1 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s11] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 7. 27. 법률 제8561호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f2 : w.endKind = some .retire
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a38] 원문: "기간을 2006. 8. 23.부터 2007. 8. 22.까지로 명시하여 근로계약을 체결한 사실"
  상급심이 수긍함: [s11] "기록에 비추어 보면 원심의 이러한 판단은 정당하고" -/
  f4 : w.hired = true
  /-- [s22] 원문: "2006. 8. 23.부터 2007. 8. 22.까지를 근로계약기간으로 하여 체결된 것이므로" -/
  f5 : w.hiredOn = some 20060823
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a88] 원문: "공소외 1의 퇴직금 2,491,850원"
  상급심에서 파기·배척되지 않음: 원심이 다시 쓴 범죄사실이다. 상고이유는 퇴직금 지급의무와 연말정산 환급금의 법리만 다투었고(s9, s12) 대법원은 상고를 모두 기각했다. -/
  f6 : w.claimIsSeverance = true
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a86] 원문: "공소외 2 주식회사 대표이사로서"
  상급심에서 파기·배척되지 않음: 원심이 다시 쓴 범죄사실이다. 상고이유는 퇴직금 지급의무와 연말정산 환급금의 법리만 다투었고(s9, s12) 대법원은 상고를 모두 기각했다. -/
  f7 : w.role = some .corpRep
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a87] 원문: "위 사업장에서 2006. 8. 23.부터 2007. 8. 22.까지 근무한"
  상급심에서 파기·배척되지 않음: 원심이 다시 쓴 범죄사실이다. 상고이유는 퇴직금 지급의무와 연말정산 환급금의 법리만 다투었고(s9, s12) 대법원은 상고를 모두 기각했다. -/
  f8 : w.ownStaff = true
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a88] 원문: "각 지급사유 발생일로부터 14일 이내에 지급하지 아니하였다"
  상급심에서 파기·배척되지 않음: 원심이 다시 쓴 범죄사실이다. 상고이유는 퇴직금 지급의무와 연말정산 환급금의 법리만 다투었고(s9, s12) 대법원은 상고를 모두 기각했다. -/
  f9 : w.paidWithin14 = some false
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a88] 원문: "당사자간 지급기일 연장에 관한 합의 없이"
  상급심에서 파기·배척되지 않음: 원심이 다시 쓴 범죄사실이다. 상고이유는 퇴직금 지급의무와 연말정산 환급금의 법리만 다투었고(s9, s12) 대법원은 상고를 모두 기각했다. -/
  f10 : w.extAgreed = some false
  /-- [판결문 전체] 해당 표기가 없다. -/
  f11 : w.severanceExcluded = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f12 : w.repExcluded = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  a1 : w.endDate = some 20070822

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Offense w ∧ ¬ Extended w := by
  have ht : Terminated w := by simp [Terminated, hf.f2]
  have hw : Worker w := Or.inr hf.f4
  refine ⟨offense_intro w hw (Or.inr (Or.inl (Or.inl ⟨hf.f7, by simp [hf.f12], Or.inl hf.f8⟩))) ht
    (Or.inl ⟨hf.f6, hw, ht, by simp [hf.f11], 20060823, 20070822, hf.f5, ha.a1, by decide, by decide⟩)
    (nonPayment_since1981 w ha.a1 (by decide) (Or.inl hf.f9)) ?_, not_extended_of_no_agreement w hf.f10⟩
  intro h
  rw [hf.f1] at h
  cases h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20070822
    hired := true
    hiredOn := some 20060823
    claimIsSeverance := true
    role := some .corpRep
    ownStaff := true
    paidWithin14 := some false
    extAgreed := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009도2357-2 — 보정용

법원의 결론: 금품 청산 의무 위반죄가 성립하고 처벌할 수 있다
[s14] 원문: "근로기준법 제36조의 ‘일체의 금품’에 포함된다고 본 것은 정당하고"

**미증명** (no_facts): 법원은 연말정산 환급금이 제36조의 금품에 해당한다는 점(owed)과 부당이득반환채권 주장의 배척만 판단했다. 그 판단은 평가 전제 owed 하나로 옮겨지는데 이를 그대로 목표로 삼을 수 없고(허용 목표에 없음), Offense w에 필요한 근로자성, 피고인의 사용자 지위, 환급금을 14일 이내에 지급하지 않았다는 인정사실 구절이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 7. 27. 법률 제8561호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f2 : w.endKind = some .retire
  /-- [s10] 원문: "이 사건 근로계약은 2007. 8. 22. 근로계약기간 만료로 종료되었으므로" -/
  f3 : w.endDate = some 20070822

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "연말정산 환급금이 근로자에게 귀속되어야 하는 금품으로서 근로기준법 제36조의 ‘일체의 금품’에 포함된다고 본 것은 정당하고" -/
  a1 : w.owed

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Terminated w ∧ w.owed := by
  have _ := hf.f1
  have _ := hf.f3
  exact ⟨by simp [Terminated, hf.f2], ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    endKind := some .retire
    endDate := some 20070822
    owed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2009도2357-3 — 보정용

법원의 결론: 죄가 성립하지 않거나 처벌할 수 없다(무죄·공소기각)
[s19] 원문: "이 사건 근로계약은 포괄임금계약으로서 그 포괄임금에 연월차휴가수당이 포함되어 있다고 본 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: lump_sum
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 근로기준법(2007. 7. 27. 법률 제8561호로 개정되기 전의 것) 제36조" -/
  f1 : w.charge = .lsa
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a58] 원문: "월차수당, 연차수당 등을 합한 금액을 월 급여액으로 정하여 지급하는 내용의 포괄임금계약이 체결되었다"
  상급심이 수긍함: [s19] "이 사건 근로계약은 포괄임금계약으로서 그 포괄임금에 연월차휴가수당이 포함되어 있다고 본 것은 정당하고" -/
  f2 : w.inLumpPay = true
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a60] 원문: "별도의 월차수당, 연차수당 지급의무가 있음을 전제로 한 이 부분 공소사실"
  상급심에서 파기·배척되지 않음: 무죄로 본 이 부분의 대상이 월차수당·연차수당이라는 것은 대법원도 같다(s17~s19). -/
  f3 : w.claimIsSeverance = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [원심 수원지방법원 2009-02-10 선고 2008노4285 · a58] 원문: "그 포괄임금약정이 근로자들에게 불리하다거나 제반 사정에 비추어 부당하다고 볼 만한 자료가 없으므로"
  상급심이 수긍함: [s19] "이 사건 근로계약은 포괄임금계약으로서 그 포괄임금에 연월차휴가수당이 포함되어 있다고 본 것은 정당하고" -/
  a1 : w.lumpFair

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offense w := by
  have _ := hf.f1
  refine not_offense_of_not_due w ?_
  rintro (h | h)
  · have e := h.1
    rw [hf.f3] at e
    cases e
  · exact h.2 ⟨hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    inLumpPay := true
    lumpFair := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Labor.WageSettlement.Cases.C2009Do2357
