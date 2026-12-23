import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2001-10-30 선고 99두4310 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-10-30_99두4310.md` (sha256 `b8d798f5f261b65a…`).
문장 대장: `docs/pit98/ledger/99두4310.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C99Du4310

namespace I4

/-!
## 쟁점 99두4310-4 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 어긋난다(시기 판단에서 처분이 위법하다)
[s27] 원문: "위 대지가 1991년 및 1992년 사업연도 동안 원고의 비업무용 부동산에 해당한다고 볼 수는 없다 할 것이다"

**미증명** (rule_gap): 이 쟁점은 법인세법상 비업무용 부동산 유예기간의 기산일인 취득시기다. 법원은 '소득세법 등 다른 세법에서의 취득시기에 관한 규정을 그대로 적용할 수는 없다'고 한 뒤 지급이자 손금불산입 규정의 취지에서 '유상승계취득의 경우 그 취득시기는 원칙적으로 당해 부동산의 대금을 청산한 날'이라는 법리를 따로 세웠다(s26). 규칙(Timing)은 소득세법 제98조·영 제162조(구 법 제27조·구 영 제53조)를 옮긴 것이고 이 법리는 규칙에 없다. 인정사실(대금 완납일 1996. 5. 9.)로 Timing.payment를 형식상 세울 수는 있으나 법원이 적용을 부정한 조문으로 증명하는 것이 되어 증명하지 않았다. 처분이 전제한 취득시기(1991·1992 사업연도 전에 취득했고 유예기간이 지났다는 것)를 날짜로 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제27조" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제53조" -/
  f2 : w.decreeBefore = some 14467
  /-- [s27] 원문: "대지를 소외 한국토지개발공사로부터 매수하여" -/
  f3 : w.acquisition = true
  /-- [s27] 원문: "소외 한국토지개발공사로부터 매수하여" -/
  f4 : w.kind = .sale
  /-- [s27] 원문: "1996. 5. 9. 그 대금을 완납한 사실" -/
  f5 : w.paid = some 19960509

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    acquisition := true
    paid := some 19960509 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.PIT.TransferDate.Cases.C99Du4310
