import VerifiedJudgeKr.Gift.Scope.Rules

/-!
# 대법원 2015-12-23 선고 2014두40722 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-12-23_2014두40722.md` (sha256 `2f36a4ca6d36c89a…`).
문장 대장: `docs/gift2/ledger/2014두40722.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.ScopeLedger.Cases.C2014Du40722

namespace I1

/-!
## 쟁점 2014두40722-1 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s10] 원문: "해당하지 아니한다는 취지로 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: loan_not_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있지 아니한 소외인은 2007. 5. 14.경부터 2010. 6. 30.경까지 원고 1에게 합계 18,754,000,000원을, 2007. 11. 7. 원고 2에게 500,000,000원을 무상으로 대여한 사실" -/
  f1 : w.deal = .moneyLoan

theorem holding (w : World) (hf : Findings w) : ¬ Holds w .useOfService := by
  intro h
  exact h.1 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deal := .moneyLoan }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두40722-2 — 검증용(사후 검증)

법원의 결론: 과세할 수 없다
[s17] 원문: "법 제2조 제3항 등에 의하여 증여세를 부과할 수 없고"

이 판결이 스스로 세운 법리로 증명함: limit_loan, loan_not_service
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있지 아니한 소외인은 2007. 5. 14.경부터 2010. 6. 30.경까지 원고 1에게 합계 18,754,000,000원을" -/
  f1 : w.deal = .moneyLoan
  /-- [s16] 원문: "법 제2조 제3항, 제41조의4 제1항 제1호, 제42조 제1항 제2호 등을 적용하여" -/
  f4 : w.grounds = [.comprehensive, .loan, .useOfService]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "특수관계에 있지 아니한 소외인" -/
  a1 : ¬ w.lenderRelated

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : NotChargeable w := by
  refine Or.inr (Or.inr ⟨by simp [hf.f4], ?_⟩)
  intro g hg h
  simp [hf.f4] at hg
  rcases hg with rfl | rfl | rfl
  · exact h.2 (Or.inl ⟨hf.f1, ha.a1⟩)
  · exact ha.a1 h.1
  · exact h.1 hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deal := .moneyLoan, grounds := [.comprehensive, .loan, .useOfService] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.ScopeLedger.Cases.C2014Du40722
