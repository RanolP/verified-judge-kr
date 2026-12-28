import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 1990-02-13 선고 89도1885 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_1990-02-13_89도1885.md` (sha256 `b1a64b784edabd16…`).
문장 대장: `docs/broker33/ledger/89도1885.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C89Do1885

namespace I1

/-!
## 쟁점 89도1885-1 — hold-out(사후 검증)

법원의 결론: 금지행위에 해당하지 않는다(죄가 성립하지 않는다)
[s11] 원문: "이를 부동산의 분양과 관련있는 증서 등의 매매를 중개한 것으로 보아서는 아니된다고 판단한 것은 옳고"

**미증명** (rule_gap): 중개대상물인 건물의 중개이면 금지된 증서의 매매 중개가 아니라는 이 판결의 법리가 규칙에 없다(Violation의 증서 부분은 목적물을 보지 않는다). 금지된 증서가 아니라는 판단을 받으면 다투어진 점을 그대로 받는 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "아파트의 특정 동, 호수에 대한 피분양자로 선정되거나 분양계약이 체결된 후에 특정아파트에 대한 매매를 중개하는 행위" -/
  f1 : w.object = some .designatedUnit
  /-- [s11] 원문: "특정아파트에 대한 매매를 중개하는 행위" -/
  f2 : w.dealRole = some .intermediary
  /-- [s11] 원문: "특정아파트에 대한 매매를 중개하는 행위" -/
  f3 : w.stage = some .forming

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : BrokerageAct w ∧ w.object = some .designatedUnit := by
  exact ⟨brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3, hf.f1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C89Do1885
