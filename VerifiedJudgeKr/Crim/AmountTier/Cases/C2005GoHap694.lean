import VerifiedJudgeKr.Crim.AmountTier.Rules

/-!
# 대구지방법원 2006-10-11 선고 2005고합694 (특정경제범죄가중처벌등에관한법률위반(사기)(인정된죄명:사기))

원문: precedent-kr `형사/하급심/대구지방법원_2006-10-11_2005고합694.md` (sha256 `ae216c089e0ad6ee…`).
문장 대장: `docs/agg3/ledger/2005고합694.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.AmountTier.Cases.C2005GoHap694

namespace I1

/-!
## 쟁점 2005고합694-1 — 보정용

법원의 결론: 가중처벌 조항에 해당하지 않는다
[s121] 원문: "그렇다면 피고인들의 이 사건 사기범행으로 취득한 이득액이 5억 이상에 해당되지 않아 피고인들에게는"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s122] 원문: "특경법 제3조 제1항을" -/
  f1 : w.law = .property
  /-- [s123] 원문: "이와 단일죄의 관계에 있는 사기죄를 유죄로 인정한 이상" -/
  f2 : w.base = some .fraud
  /-- [s118] 원문: "2005. 6. 21. 기준 감정가가 523,980,000원이므로" -/
  f3 : ∃ m b, w.acts = [⟨.encumbered m b, .self, none, none, none⟩] ∧ m ≤ 523980000
  /-- [s118] 원문: "이 사건 사기 범죄로 피고인들이 취득한 부동산" -/
  f4 : w.exhaustive = true
  /-- [s117] 원문: "공소외 2 주식회사의 경영권을 취득한 시점인 2004. 6. 16.경" -/
  f5 : w.endedOn = some 20040616
  /-- [판결문 전체] 해당 표기가 없다. -/
  f6 : w.lowerOn = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f7 : w.citedOldBefore = none
  /-- [s117] 원문: "이미 북대구농협의 대출채무 230,000,000원이 제1순위 근저당권(채권최고액은 322,000,000원이었다)에 의하여 담보되어 있었고" -/
  f8 : ∃ m, w.acts = [⟨.encumbered m 230000000, .self, none, none, none⟩]

theorem holding (w : World) (hf : Findings w) : Excluded w := by
  obtain ⟨m, b, hacts, hm0⟩ := hf.f3
  obtain ⟨m', hm'⟩ := hf.f8
  have hb : b = 230000000 := by rw [hacts] at hm'; simp at hm'; exact hm'.2
  subst hb
  have hs : sumActs (countedActs w) = max 0 (m - 230000000) := by
    simp [countedActs, hacts, sumActs, Gain.value]
  have hle : max 0 (m - 230000000) < (500000000 : Int) := by
    rcases Int.le_total 0 (m - 230000000) with h | h
    · rw [Int.max_eq_right h]; exact Int.lt_of_le_of_lt (Int.sub_le_sub_right hm0 _) (by decide)
    · rw [Int.max_eq_left h]; decide
  refine ⟨by simp [DomesticOk, hf.f1], Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hf.f1], hf.f4, ?_, ?_⟩)))⟩
  · rw [hacts]; intro x hx
    simp at hx; subst hx
    exact Int.le_max_left _ _
  · rw [hs]
    generalize max 0 (m - 230000000) = g at hle
    have h1 : ¬ (500000000 : Int) ≤ g := Int.not_le.mpr hle
    have h2 : ¬ (5000000000 : Int) ≤ g := fun h => h1 (Int.le_trans (by decide) h)
    simp only [Applies, hf.f1, hf.f5, hf.f6, hf.f7]
    simp [lightest, versionAt, versions, Version.bracket, weight, List.filter, List.find?, h1, h2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base0 with
    law := .property
    base := some .fraud
    acts := [⟨.encumbered 523980000 230000000, .self, none, none, none⟩]
    exhaustive := true
    endedOn := some 20040616 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, ⟨523980000, 230000000, rfl, by decide⟩, rfl, rfl, rfl, rfl, ⟨523980000, rfl⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.AmountTier.Cases.C2005GoHap694
