import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 2007-05-10 선고 2006두16182 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-05-10_2006두16182.md` (sha256 `dbd92754d070b390…`).
문장 대장: `docs/pit96/ledger/2006두16182.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C2006Du16182

namespace I1

/-!
## 쟁점 2006두16182-1 — 보정용

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s10] 원문: "실지거래가액으로 산정한 이 사건 처분이 적법하다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "위 주택과 아파트의 양도차익을 구 소득세법 제96조 제1항 제7호, 구 소득세법 시행령 제162조의2 제5항에 의하여 실지거래가액으로 산정한 이 사건 처분" -/
  f1 : w.assessed = .actual
  /-- [s10] 원문: "이 사건 주택 및 아파트의 양도 당시" -/
  f2 : w.isHouse = true
  /-- [s10] 원문: "임대주택인 이 사건 다가구주택을 포함하여 3주택 이상을 소유하고 있었으므로" -/
  f3 : ∃ n, w.housesOwned = some n ∧ 3 ≤ n
  /-- [s10] 원문: "이 사건 주택 및 아파트의 양도 당시" -/
  f4 : w.asset = .realty
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것)" -/
  f5 : w.lawBefore = some 7837
  /-- [m1] 원문: "구 소득세법 시행령(2003. 12. 30. 대통령령 제18173호로 개정되기 전의 것) 제162조의2 제5항" -/
  f6 : w.decreeBefore = some 18173
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.transferDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f8 : w.assessDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f9 : w.decreeAsOf = none

theorem holding (w : World) (hf : Findings w) : Lawful w := by
  obtain ⟨n, hn, h3⟩ := hf.f3
  have hS : StdEra w := ⟨by simp [LawHas, Has, hf.f7, hf.f5], by simp [LawLacks, Lacks, hf.f7, hf.f5], Or.inl hf.f4⟩
  have hD : EraD w := ⟨hS, by simp [LawHas, Has, hf.f7, hf.f5]⟩
  have hnB : ¬ EraB w := by
    intro hB
    have h := hB.2
    simp [Dec1996Off, Lacks, hf.f8, hf.f6, hf.f9] at h
  simp only [Lawful, hf.f1]
  exact Or.inr (Or.inr ⟨hS, Or.inr ⟨⟨.threeHouses n hD (by simp [DecHas, Has, hf.f7, hf.f6]) hf.f2 hn h3, fun hB => absurd hB hnB⟩, fun hE => hnB hE.1⟩⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    assessed := .actual
    isHouse := true
    housesOwned := some 3
    lawBefore := some 7837
    decreeBefore := some 18173 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨3, rfl, by decide⟩, rfl, rfl, rfl, rfl, rfl, rfl⟩

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C2006Du16182
