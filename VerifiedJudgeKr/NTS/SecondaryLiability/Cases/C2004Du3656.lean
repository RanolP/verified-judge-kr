import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 2005-11-25 선고 2004두3656 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-11-25_2004두3656.md` (sha256 `8889ea265f0e6f5a…`).
문장 대장: `docs/nts39/ledger/2004두3656.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C2004Du3656

namespace I2

/-!
## 쟁점 2004두3656-2 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s28] 원문: "원심의 위와 같은 조치는 옳다고 여겨지고, 거기에 상고이유에서 주장하는 바와 같은 채증법칙 위배로 인한 사실오인, 심리미진 및 과점주주에 관한 법리오해 등의 위법이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: law_at_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "구 국세기본법(1998. 12. 28. 법률 제5579호로 개정된 것, 이하 ‘개정 국세기본법’이라 한다)" -/
  f1 : w.lawBefore = none
  /-- [s33] 원문: "납세고지서에 의하여 지정한 납기일인 1999. 7. 15." -/
  f2 : w.primaryDue = 19990715
  /-- [s13] 원문: "이 사건 각 부가가치세 납세의무 성립일인 1997. 12. 31. 및 1998. 6. 30. 현재" -/
  f3 : w.accrualDate = 19971231 ∨ w.accrualDate = 19980630
  /-- [s13] 원문: "소외 주식회사 삼신종합상사(이하 ‘소외 회사’라 한다)의 총발행주식 20,000주 중 원고가 7,000주(35%)" -/
  f4 : w.role = .shareholder
  /-- [s13] 원문: "총발행주식 20,000주 중 원고가 7,000주(35%)" -/
  f5 : ({ rel := .self, bp := 3500, status := .registered } : Holder) ∈ w.holders
  /-- [s14] 원문: "1이 6,000주(30%)" -/
  f6 : ({ rel := .spouse, bp := 3000, status := .registered } : Holder) ∈ w.holders
  /-- [s15] 원문: "2가 7,000주(35%)를 각 소유하는 것으로 주주명부상 등재되어 있고" -/
  f7 : ({ rel := .affinity 2, bp := 3500, status := .registered } : Holder) ∈ w.holders
  /-- [s13] 원문: "비상장법인인 소외 주식회사 삼신종합상사" -/
  f8 : w.listing = .unlisted

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "달리 이를 인정할 증거가 없다는 이유로 배척하였는바, 기록에 비추어 살펴보면, 원심의 위와 같은 조치는 옳다고 여겨지고" -/
  a1 : ¬ w.nominal ({ rel := .self, bp := 3500, status := .registered } : Holder) ∧ ¬ w.nominal ({ rel := .spouse, bp := 3000, status := .registered } : Holder)
  /-- [s29] 원문: "원고등이 소외 회사의 발생주식총액의 100분의 51 이상의 주식에 관한 권리를 실질적으로 행사한 과점주주에 해당한다는 이유로" -/
  a2 : w.exercises

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Obligor39 w := by
  have hY : Y1999 w := by
    simp only [Y1999, hf.f1]
    refine ⟨by simp [hf.f2], ?_⟩
    rcases hf.f3 with h | h <;> simp [h]
  have hT : ThresholdMet w 6500 := by
    refine Or.inl ⟨?_, by decide⟩
    simp only [Thr51, hf.f1]
    rcases hf.f3 with h | h <;> simp [h]
  have hM : Majority w := by
    rcases pair_sublist hf.f5 hf.f6 (by decide) with h | h
    all_goals
      refine ⟨_, h, ⟨{ rel := .self, bp := 3500, status := .registered }, by simp, rfl⟩, ?_, hT⟩
      intro x hx
      simp at hx
      rcases hx with rfl | rfl
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.1⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.2⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.2⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.1⟩), Or.inl trivial⟩
  exact .exercise1999 hY ⟨Or.inl hf.f4, hM⟩ ha.a2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    primaryDue := 19990715
    accrualDate := 19971231
    role := .shareholder
    holders := [{ rel := .self, bp := 3500, status := .registered }, { rel := .spouse, bp := 3000, status := .registered }, { rel := .affinity 2, bp := 3500, status := .registered }]
    exercises := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2004두3656-3 — 보정용

법원의 결론: 제2차 납세의무를 진다
[s36] 원문: "개정 국세기본법 제39조 제1항 제2호 (가)목에 의하여 원고등의 각 그 소유주식 비율에 따른 금액을 한도로 제한된다고 할 것임에도"

이 판결이 스스로 세운 법리로 증명함: law_at_accrual
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "납세고지서에 의하여 지정한 납기일인 1999. 7. 15." -/
  f2 : w.primaryDue = 19990715
  /-- [s13] 원문: "이 사건 각 부가가치세 납세의무 성립일인 1997. 12. 31. 및 1998. 6. 30. 현재" -/
  f3 : w.accrualDate = 19971231 ∨ w.accrualDate = 19980630
  /-- [s13] 원문: "소외 주식회사 삼신종합상사(이하 ‘소외 회사’라 한다)의 총발행주식 20,000주 중 원고가 7,000주(35%)" -/
  f4 : w.role = .shareholder
  /-- [s13] 원문: "총발행주식 20,000주 중 원고가 7,000주(35%)" -/
  f5 : ({ rel := .self, bp := 3500, status := .registered } : Holder) ∈ w.holders
  /-- [s14] 원문: "1이 6,000주(30%)" -/
  f6 : ({ rel := .spouse, bp := 3000, status := .registered } : Holder) ∈ w.holders
  /-- [s15] 원문: "2가 7,000주(35%)를 각 소유하는 것으로 주주명부상 등재되어 있고" -/
  f7 : ({ rel := .affinity 2, bp := 3500, status := .registered } : Holder) ∈ w.holders
  /-- [s13] 원문: "비상장법인인 소외 주식회사 삼신종합상사" -/
  f8 : w.listing = .unlisted

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "달리 이를 인정할 증거가 없다는 이유로 배척하였는바, 기록에 비추어 살펴보면, 원심의 위와 같은 조치는 옳다고 여겨지고" -/
  a1 : ¬ w.nominal ({ rel := .self, bp := 3500, status := .registered } : Holder) ∧ ¬ w.nominal ({ rel := .spouse, bp := 3000, status := .registered } : Holder)

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ShareCapped w := by
  have hT : ThresholdMet w 6500 := by
    cases hl : w.lawBefore with
    | none =>
      rcases Nat.lt_or_ge w.accrualDate 20070101 with h | h
      · exact Or.inl ⟨by simpa [Thr51, hl] using h, by decide⟩
      · exact Or.inr ⟨by simpa [Thr50, hl] using h, by decide⟩
    | some n =>
      rcases Nat.lt_or_ge 8139 n with h | h
      · exact Or.inr ⟨by simpa [Thr50, hl] using h, by decide⟩
      · exact Or.inl ⟨by simpa [Thr51, hl] using h, by decide⟩
  have hM : Majority w := by
    rcases pair_sublist hf.f5 hf.f6 (by decide) with h | h
    all_goals
      refine ⟨_, h, ⟨{ rel := .self, bp := 3500, status := .registered }, by simp, rfl⟩, ?_, hT⟩
      intro x hx
      simp at hx
      rcases hx with rfl | rfl
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.1⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.2⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.2⟩), Or.inl trivial⟩
    · exact ⟨Or.inr (Or.inl ⟨rfl, ha.a1.1⟩), Or.inl trivial⟩
  exact ⟨Or.inl (by rw [hf.f2]; decide), Or.inl hf.f4, hM⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    primaryDue := 19990715
    accrualDate := 19971231
    role := .shareholder
    holders := [{ rel := .self, bp := 3500, status := .registered }, { rel := .spouse, bp := 3000, status := .registered }, { rel := .affinity 2, bp := 3500, status := .registered }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.SecondaryLiability.Cases.C2004Du3656
