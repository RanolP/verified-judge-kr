import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1992-05-12 선고 91누9015 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-12_91누9015.md` (sha256 `c8d43037bdc82ee9…`).
문장 대장: `docs/nts48/ledger/91누9015.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C91Nu9015

namespace I2

/-!
## 쟁점 91누9015-2 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s15] 원문: "이 사건 가산세부과가 적법하다"

**미증명** (rule_gap): 다툼: 당초 면제되었던 취득세라는 사정이 신고의무 해태의 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "당초에 일단 면제되었던 경우라고 하여 … 정당한 사유에 해당한다고도 볼 수 없으므로"는 결론 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원고가 이 사건 토지를 취득한 날로부터 1년 이내에 이를 원고법인의 고유목적에 사용하지 아니한 사실" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS.Penalty.Cases.C91Nu9015
