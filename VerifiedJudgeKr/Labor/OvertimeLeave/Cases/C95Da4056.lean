import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 1997-04-25 선고 95다4056 (임금)

원문: precedent-kr `민사/대법원/대법원_1997-04-25_95다4056.md` (sha256 `a2be696bb02e12b0…`).
문장 대장: `docs/overt56/ledger/95다4056.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C95Da4056

namespace I1

/-!
## 쟁점 95다4056-1 — hold-out(사후 검증)

법원의 결론: 근로시간·휴게·휴일 규정의 적용에서 제외되지 않는다
[s24] 원문: "원고들에 대하여는 근로기준법상의 근로시간, 휴게와 휴일에 관한 규정이 적용된다 할 것이다."

이 판결이 스스로 세운 법리로 증명함: approval_not_shown
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "피고가 청원경찰에 대하여 근로기준법상의 근로시간 등의 적용배제에 관한 노동부장관의 인가를 받았음에 대한 아무런 주장·입증이 없으므로" -/
  f1 : w.approval ≠ some true

theorem holding (w : World) (hf : Findings w) : ¬ (w.industry = some .farming ∨ w.industry = some .livestockFishery ∨ SupervisorExempt w ∨ w.confidentialWork) → ¬ Exempt63 w := by
  intro ho he
  rcases he with h | h | h | h | h
  · exact ho (Or.inl h)
  · exact ho (Or.inr (Or.inl h))
  · exact hf.f1 h.2
  · exact ho (Or.inr (Or.inr (Or.inl h)))
  · exact ho (Or.inr (Or.inr (Or.inr h)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.OvertimeLeave.Cases.C95Da4056
