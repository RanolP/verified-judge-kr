import VerifiedJudgeKr.Labor.OvertimeLeave.Rules

/-!
# 대법원 2003-04-22 선고 2003다10650 (임금등)

원문: precedent-kr `민사/대법원/대법원_2003-04-22_2003다10650.md` (sha256 `4064e9f26f8cf181…`).
문장 대장: `docs/overt56/ledger/2003다10650.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.OvertimeLeave.Cases.C2003Da10650

namespace I1

/-!
## 쟁점 2003다10650-1 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "가족수당 및 중식대 모두 통상임금의 산정시 포함될 수 없다고 판단한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "가족수당은 부양가족이 있는 근로자에게만 지급되었던 것" -/
  f1 : w.recipients = some .byFamily

theorem holding (w : World) (hf : Findings w) : NotOrdinary w := by
  exact Or.inr (Or.inr (Or.inl hf.f1))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    recipients := some .byFamily }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2003다10650-2 — 보정용

법원의 결론: 그 임금은 통상임금에 해당하지 않는다
[s10] 원문: "가족수당 및 중식대 모두 통상임금의 산정시 포함될 수 없다고 판단한 것은 정당하고"

**미증명** (vocab_gap): 법원이 든 사정은 중식대를 상근자에 한하여 현물로 지급하고, 현물을 받지 않은 근로자에게 그에 상당하는 금품이 제공되었음을 인정할 수 없다는 것(s10)이다. 현물지급이 불가능한 지역의 근무자에게 현금으로 지급할 수 있다는 규정도 인정했다. 그런데 현물 급식과 대체 금품의 유무를 담는 필드가 없고 그런 임금을 통상임금에서 빼는 규칙도 없다. "상근자"가 근로 관련 기준(byJob)인지 그 밖의 기준(byOther)인지 판결문이 말하지 않아 recipients도 옮기지 않았다.
-/

end I2

end VJK.Labor.OvertimeLeave.Cases.C2003Da10650
