import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 1983-09-27 선고 83누344 (이자소득세등부과처분)

원문: precedent-kr `세무/대법원/대법원_1983-09-27_83누344.md` (sha256 `af5b7e58579bd69f…`).
문장 대장: `docs/pit127/ledger/83누344.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C83Nu344

namespace I1

/-!
## 쟁점 83누344-1 — hold-out(사후 검증)

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s9] 원문: "원심의 위 인정판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고가위 금 120,600,000원의 사채이자를 지급하였다고 인정할 증거가 없다" -/
  f1 : w.paid ≠ some true

theorem holding (w : World) (hf : Findings w) : ¬ PayerOfIncome w := by
  intro h
  exact hf.f1 h.1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Withholding.Cases.C83Nu344
