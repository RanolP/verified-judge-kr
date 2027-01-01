import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2004-10-15 선고 2003두5235 (갑종근로소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-10-15_2003두5235.md` (sha256 `188ec3c90236310a…`).
문장 대장: `docs/cit52/ledger/2003두5235.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2003Du5235

namespace I1

/-!
## 쟁점 2003두5235-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "원심의 위와 같은 사실인정 및 판단은 정당하고"

**미증명** (rule_gap): 법원은 '무상 또는 저율 대부'라는 사실의 증명책임이 과세관청에 있고 이자약정이 가장행위라고 단정할 증거가 부족하다는 이유로 부인하지 않았다. 규칙에는 증명책임 법리가 없고, ¬ Below w를 끌어내려면 제89조(구 제47조)의 다른 시가 방법(비교가격 등)이 없다는 사실이 필요한데 그런 구절이 없다. 약정 이자율(당좌대월이자율과 그보다 높은 차입이자율 가운데 높은 쪽)이 규칙상 시가 이자율(MarketRate)보다 낮지 않다는 것과 특수관계는 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m2] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m5] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제7호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s9] 원문: "수시로 금전을 대여하였다가 변제받는 방식으로 금전소비대차 거래를 해 온 사실" -/
  f3 : w.form = .lending
  /-- [s9] 원문: "원고의 출자자로서 대표사원인 김영준" -/
  f4 : ∃ h, Tie.shareholder h ∈ w.tiesFromTaxpayer
  /-- [s9] 원문: "김영준이 원고 회사의 대표자이고" -/
  f5 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s9] 원문: "이자는 회계연도 중 회사가 부담한 지급이자의 이율이 당좌대월 이자율보다 높은 것이 있을 때는 그 이율로 하고" -/
  f6 : ∀ h, w.higherBorrowingRate = some h → w.overdraftRate ≤ h → w.price = h
  /-- [s9] 원문: "당좌대월 이자율보다 낮은 경우에는 당좌대월 이자율로 하며" -/
  f7 : (w.higherBorrowingRate = none ∨ ∃ h, w.higherBorrowingRate = some h ∧ h < w.overdraftRate) → w.price = w.overdraftRate
  /-- [s9] 원문: "변제기의 정함이 없이" -/
  f8 : w.fixedTerm = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Related w ∧ ∀ r, MarketRate w r → r ≤ w.price := by
  refine ⟨Or.inl ⟨.officerOrEmployee, hf.f5, trivial⟩, ?_⟩
  intro r hr
  have hd : w.decreeBefore = some 15970 := hf.f2
  cases hr with
  | electedOverdraft h1 _ => simp [Rate2011On, decreeHas, hd] at h1
  | over5y h1 _ _ => simp [Rate2011On, decreeHas, hd] at h1
  | weighted2011 r h1 _ _ _ => simp [Rate2011On, decreeHas, hd] at h1
  | fallback2011 h1 _ => simp [Rate2011On, decreeHas, hd] at h1
  | weighted2009 r _ h2 _ _ => simp [Rate2009On, decreeHas, hd] at h2
  | overdraft2009 _ h2 _ => simp [Rate2009On, decreeHas, hd] at h2
  | weighted2007 r _ _ h3 _ => simp [Rate2007On, decreeHas, hd] at h3
  | fallback2007 _ _ h3 _ => simp [Rate2007On, decreeHas, hd] at h3
  | higher =>
    have := hf.f6 _ ‹w.higherBorrowingRate = some _› ‹w.overdraftRate ≤ _›
    omega
  | overdraft _ _ _ hc =>
    rcases hc with hn | ho | hh | ⟨h, he, hl⟩
    · have := hf.f7 (Or.inl hn)
      omega
    · exact ho.2.2.2.2
    · simp [Housing2004On, decreeHas, hd] at hh
    · have := hf.f7 (Or.inr ⟨h, he, hl⟩)
      omega

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    tiesFromTaxpayer := [.shareholder {}, .officerOrEmployee] }

theorem consistent : Findings model := by
  refine ⟨rfl, rfl, rfl, ⟨{}, by simp [model, World.base]⟩, by simp [model, World.base], ?_, ?_, rfl⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2003Du5235
