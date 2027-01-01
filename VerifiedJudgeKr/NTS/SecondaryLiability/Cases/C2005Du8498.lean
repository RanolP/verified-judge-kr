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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "각 해당 납세고지서에서 지정한 납기일인 2000. 1. 30." -/
  f2 : w.primaryDue = 20000130
  /-- [s18] 원문: "태천건설의 발행주식총수의 100분의 49에 해당하는 주식을 소유하고 있으면서" -/
  f3 : w.role = .shareholder
  /-- [s18] 원문: "원고는 이 사건 부가가치세 및 법인세의 각 납세의무 성립일 현재 태천건설의 발행주식총수의 100분의 49에 해당하는 주식을 소유하고 있으면서" -/
  f4 : ({ rel := .self, bp := 4900 } : Holder) ∈ w.holders
  /-- [s21] 원문: "3 명의로 되어 있는 나머지 주식들(1998. 12. 31. 당시 합계 100분의 51)의 실제 소유자로서" -/
  f5 : ({ rel := .spouse, bp := 5100 } : Holder) ∈ w.holders

theorem holding (w : World) (hf : Findings w) : ShareCapped w := by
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
  have hOwn : OwnMajority w := by
    rcases pair_sublist hf.f4 hf.f5 (by decide) with h | h
    all_goals
      refine ⟨_, h, ⟨{ rel := .self, bp := 4900 }, by simp, rfl⟩, ?_, hT⟩
      intro x hx
      simp at hx
      rcases hx with rfl | rfl <;> exact ⟨rfl, trivial⟩
  exact ⟨Or.inl (by rw [hf.f2]; decide), Or.inl hf.f3, majority_of_own w hOwn⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    primaryDue := 20000130
    accrualDate := 19981231
    role := .shareholder
    holders := [{ rel := .self, bp := 4900 }, { rel := .spouse, bp := 5100 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두8498-2 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s23] 원문: "개정 국세기본법 제39조 제1항 제2호 (가)목 소정의 제2차 납세의무자에 해당한다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: exercise_status, joint_exercise
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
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
  /-- [s14] 원문: "태천건설의 1997, 1998년도 1, 2기분 부가가치세 및 1998 사업연도 귀속 법인세에 대한 것으로서" -/
  f6 : w.accrualDate < 20120101
  /-- [s21] 원문: "태천건설의 공사 수주 및 시공을 담당하는 등" -/
  f7 : Act.runs ∈ w.acts
  /-- [s18] 원문: "1997. 3. 19.부터 2004. 3. 10.까지 태천건설의 대표이사로 법인등기부상 등재되어 있는 자" -/
  f8 : Act.officer ∈ w.acts

theorem holding (w : World) (hf : Findings w) : Obligor39 w := by
  have hY : Y1999 w := by
    simp only [Y1999, hf.f1]
    exact ⟨by simp [hf.f2], hf.f6⟩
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
  have hOwn : OwnMajority w := by
    rcases pair_sublist hf.f4 hf.f5 (by decide) with h | h
    all_goals
      refine ⟨_, h, ⟨{ rel := .self, bp := 4900 }, by simp, rfl⟩, ?_, hT⟩
      intro x hx
      simp at hx
      rcases hx with rfl | rfl <;> exact ⟨rfl, trivial⟩
  exact .exerciseShown1999 hY ⟨Or.inl hf.f3, majority_of_own w hOwn⟩ ⟨hOwn, hf.f8, Or.inr (Or.inl hf.f7)⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    role := .shareholder
    primaryDue := 20000130
    accrualDate := 19981231
    holders := [{ rel := .self, bp := 4900 }, { rel := .spouse, bp := 5100 }]
    acts := [.runs, .officer] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.SecondaryLiability.Cases.C2005Du8498
