import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2024-09-12 선고 2021두35308 (법인세부과처분취소[손해배상금의 손금산입 여부가 문제된 사건])

원문: precedent-kr `세무/대법원/대법원_2024-09-12_2021두35308.md` (sha256 `c0bd28fb2f7897ef…`).
문장 대장: `docs/cit19/ledger/2021두35308.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2021Du35308

namespace I1

/-!
## 쟁점 2021두35308-1 — 검증용(사후 검증)

법원의 결론: 손금에 산입한다
[s20] 원문: "이 사건 손해배상금은 ○○은행의 사업과 관련하여 지출된 비용으로서 일반적으로 인정되는 통상적인 것이므로 손금에 해당한다고 보아야 한다"

**미증명** (rule_gap): 확정판결에 따른 손해배상금이 사회질서에 반하지 않고 통상적인지는 이 판결이 이 사건에 적용해 판단했을 뿐 일반 규칙으로 말하지 않았다. '통상적'을 받으면 결론을 되풀이한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "손해배상금 및 지연손해금(이하 ‘이 사건 손해배상금’이라 한다)을 지급하였고" -/
  f1 : w.paid = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.paid = some true := by
  exact hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2021Du35308
