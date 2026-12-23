import VerifiedJudgeKr.PIT.TransferDate.Rules

/-!
# 대법원 2012-12-13 선고 2010두12033 (양도소득세경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-12-13_2010두12033.md` (sha256 `e67e5e437fd2208c…`).
문장 대장: `docs/pit98/ledger/2010두12033.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.TransferDate.Cases.C2010Du12033

namespace I1

/-!
## 쟁점 2010두12033-1 — 보정용

법원의 결론: 처분이 전제한 양도·취득시기가 법령상 시기와 맞다(시기 판단에서 처분이 적법하다)
[s16] 원문: "원심의 위와 같은 판단은 앞서 본 법리에 기초한 것으로 보이고, 거기에 상고이유에서 주장하는 바와 같이 실질과세의 원칙 및 세법해석의 원칙이나 양도 자산의 취득시기 및 보유기간 등에 관한 법리를 오해하는 등의 위법이 없다"

**미증명** (no_facts): 법원은 조합원 수분양권 양수인의 보유기간이 수분양권 양수일이 아니라 신축주택의 취득일부터라고만 판단했다. 판결문에는 날짜가 하나도 없다: 수분양권 양수일, 대금청산일, 신축아파트가 완성된 날, 등기일, 양도일, 처분이 전제한 취득시기가 모두 적혀 있지 않다. '완성되지 아니한 자산을 취득했고 대금청산일까지 완성되지 않았다'는 판단 구절도 이 사건 사실에 관해서는 없다(s10은 조문 소개).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2006. 12. 30. 법률 제8144호로 개정되기 전의 것)" -/
  f1 : w.lawBefore = some 8144
  /-- [m1] 원문: "구 소득세법 시행령(2007. 2. 28. 대통령령 제19890호로 개정되기 전의 것) 제162조 제2항" -/
  f2 : w.decreeBefore = some 19890
  /-- [s15] 원문: "이 사건 신축아파트의 보유기간은 이 사건 신축아파트의 취득일부터" -/
  f3 : w.acquisition = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8144
    decreeBefore := some 19890
    acquisition := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.TransferDate.Cases.C2010Du12033
