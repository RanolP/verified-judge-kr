import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 2009-11-12 선고 2007두12422 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2009-11-12_2007두12422.md` (sha256 `c0e640e5bbd0e24f…`).
문장 대장: `docs/cit19/ledger/2007두12422.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C2007Du12422

namespace I1

/-!
## 쟁점 2007두12422-1 — 보정용

법원의 결론: 손금에 산입한다
[s11] 원문: "위와 같은 원심판단은 정당하고"

**미증명** (rule_gap): 판매부대비용인지 접대비인지, 통상적 비용인지는 지출의 경위·목적·액수를 종합해 판단한다. 인정된 사정(신규시장 개척 목적, 사전약정, 비중)을 손금으로 잇는 규칙이 없고, 그 결론 말을 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "모두 사전약정에 따라 제한적으로 현금으로 지급된 점" -/
  f1 : w.paid = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C2007Du12422
