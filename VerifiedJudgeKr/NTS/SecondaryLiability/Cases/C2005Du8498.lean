import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2006-12-22 선고 2005두8498 (제2차납세의무지정취소)

원문: precedent-kr `세무/대법원/대법원_2006-12-22_2005두8498.md` (sha256 `abbb055ceea20d76…`).
문장 대장: `docs/nts39/ledger/2005두8498.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2005Du8498

namespace I1

/-!
## 쟁점 2005두8498-1 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s25] 원문: "개정 국세기본법 제39조 제1항 단서에 따라 원고의 소유주식 비율에 따른 금액을 한도로 제한된다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "국세기본법(1998. 12. 28. 법률 제5579호로 개정되어 1999. 1. 1.부터 시행된 것, 이하 ‘개정 국세기본법’이라 한다)" -/
  f1 : w.lawBefore = none
  /-- [s14] 원문: "각 해당 납세고지서에서 지정한 납기일인 2000. 1. 30." -/
  f2 : w.primaryDue = 20000130
  /-- [s18] 원문: "태천건설의 발행주식총수의 100분의 49에 해당하는 주식을 소유하고 있으면서" -/
  f3 : w.role = .shareholder
  /-- [s18] 원문: "원고는 이 사건 부가가치세 및 법인세의 각 납세의무 성립일 현재 태천건설의 발행주식총수의 100분의 49에 해당하는 주식을 소유하고 있으면서" -/
  f4 : ({ rel := .self, bp := 4900 } : Holder) ∈ w.holders
  /-- [s21] 원문: "3 명의로 되어 있는 나머지 주식들(1998. 12. 31. 당시 합계 100분의 51)의 실제 소유자로서" -/
  f5 : ({ rel := .spouse, bp := 5100 } : Holder) ∈ w.holders

theorem holding (w : World) (hf : Findings w) : ShareCapped w := by
  have key : ∀ (l : List Holder) (a b : Holder), a ∈ l → b ∈ l → a ≠ b → [a, b].Sublist l ∨ [b, a].Sublist l := by
    intro l a b hma hmb hne
    obtain ⟨s, t, rfl⟩ := List.append_of_mem hma
    rcases List.mem_append.mp hmb with h | h
    · exact Or.inr ((List.singleton_sublist.mpr h).append (List.singleton_sublist.mpr (List.mem_cons_self a t)))
    · rcases List.mem_cons.mp h with h | h
      · exact absurd h.symm hne
      · exact Or.inl (((List.singleton_sublist.mpr h).cons₂ a).trans (List.sublist_append_right s _))
  have hT : ThresholdMet w 10000 := by
    cases hl : w.lawBefore with
    | none =>
      rcases Nat.lt_or_ge w.accrualDate 20070101 with h | h
      · exact Or.inl ⟨by simpa [Thr51, hl] using h, by decide⟩
      · exact Or.inr ⟨by simpa [Thr50, hl] using h, by decide⟩
    | some n =>
      rcases Nat.lt_or_ge 8139 n with h | h
      · exact Or.inr ⟨by simpa [Thr50, hl] using h, by decide⟩
      · exact Or.inl ⟨by simpa [Thr51, hl] using h, by decide⟩
  refine ⟨by simp [CapLaw, hf.f1, hf.f2], Or.inl hf.f3, ?_⟩
  rcases key w.holders _ _ hf.f4 hf.f5 (by decide) with h | h
  · refine ⟨_, h, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, hT⟩
    intro x hx
    simp at hx
    rcases hx with rfl | rfl <;> exact ⟨Or.inl rfl, Or.inl trivial⟩
  · refine ⟨_, h, ⟨_, List.mem_cons_of_mem _ (List.mem_cons_self _ _), rfl⟩, ?_, hT⟩
    intro x hx
    simp at hx
    rcases hx with rfl | rfl <;> exact ⟨Or.inl rfl, Or.inl trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    primaryDue := 20000130
    accrualDate := 19981231
    role := .shareholder
    holders := [{ rel := .self, bp := 4900 }, { rel := .spouse, bp := 5100 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두8498-2 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s23] 원문: "개정 국세기본법 제39조 제1항 제2호 (가)목 소정의 제2차 납세의무자에 해당한다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "국세기본법(1998. 12. 28. 법률 제5579호로 개정되어 1999. 1. 1.부터 시행된 것, 이하 ‘개정 국세기본법’이라 한다)" -/
  f1 : w.lawBefore = none
  /-- [s14] 원문: "각 해당 납세고지서에서 지정한 납기일인 2000. 1. 30." -/
  f2 : w.primaryDue = 20000130
  /-- [s18] 원문: "태천건설의 발행주식총수의 100분의 49에 해당하는 주식을 소유하고 있으면서" -/
  f3 : w.role = .shareholder
  /-- [s18] 원문: "원고는 이 사건 부가가치세 및 법인세의 각 납세의무 성립일 현재 태천건설의 발행주식총수의 100분의 49에 해당하는 주식을 소유하고 있으면서" -/
  f4 : ({ rel := .self, bp := 4900 } : Holder) ∈ w.holders
  /-- [s21] 원문: "3 명의로 되어 있는 나머지 주식들(1998. 12. 31. 당시 합계 100분의 51)의 실제 소유자로서" -/
  f5 : ({ rel := .spouse, bp := 5100 } : Holder) ∈ w.holders

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "그 납세의무가 성립된 당시에 시행되는 법령인 개정 국세기본법이 적용된다고 할 것이다" -/
  a1 : Y1999 w
  /-- [s22] 원문: "소외 1과 더불어 위 회사의 발행주식총수의 100분의 51 이상의 주식에 관한 권리를 실질적으로 행사하는 자로서" -/
  a2 : w.exercises

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  have key : ∀ (l : List Holder) (a b : Holder), a ∈ l → b ∈ l → a ≠ b → [a, b].Sublist l ∨ [b, a].Sublist l := by
    intro l a b hma hmb hne
    obtain ⟨s, t, rfl⟩ := List.append_of_mem hma
    rcases List.mem_append.mp hmb with h | h
    · exact Or.inr ((List.singleton_sublist.mpr h).append (List.singleton_sublist.mpr (List.mem_cons_self a t)))
    · rcases List.mem_cons.mp h with h | h
      · exact absurd h.symm hne
      · exact Or.inl (((List.singleton_sublist.mpr h).cons₂ a).trans (List.sublist_append_right s _))
  have hT : ThresholdMet w 10000 := by
    cases hl : w.lawBefore with
    | none =>
      rcases Nat.lt_or_ge w.accrualDate 20070101 with h | h
      · exact Or.inl ⟨by simpa [Thr51, hl] using h, by decide⟩
      · exact Or.inr ⟨by simpa [Thr50, hl] using h, by decide⟩
    | some n =>
      rcases Nat.lt_or_ge 8139 n with h | h
      · exact Or.inr ⟨by simpa [Thr50, hl] using h, by decide⟩
      · exact Or.inl ⟨by simpa [Thr51, hl] using h, by decide⟩
  refine .exercise1999 ha.a1 ⟨Or.inl hf.f3, ?_⟩ ha.a2
  rcases key w.holders _ _ hf.f4 hf.f5 (by decide) with h | h
  · refine ⟨_, h, ⟨_, List.mem_cons_self _ _, rfl⟩, ?_, hT⟩
    intro x hx
    simp at hx
    rcases hx with rfl | rfl <;> exact ⟨Or.inl rfl, Or.inl trivial⟩
  · refine ⟨_, h, ⟨_, List.mem_cons_of_mem _ (List.mem_cons_self _ _), rfl⟩, ?_, hT⟩
    intro x hx
    simp at hx
    rcases hx with rfl | rfl <;> exact ⟨Or.inl rfl, Or.inl trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    primaryDue := 20000130
    accrualDate := 19981231
    role := .shareholder
    holders := [{ rel := .self, bp := 4900 }, { rel := .spouse, bp := 5100 }]
    exercises := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base, Y1999]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C2005Du8498
