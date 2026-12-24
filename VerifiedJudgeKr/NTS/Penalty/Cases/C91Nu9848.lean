import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 1992-04-28 선고 91누9848 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누9848.md` (sha256 `11aeae3b2d89374a…`).
문장 대장: `docs/nts48/ledger/91누9848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C91Nu9848

namespace I3

/-!
## 쟁점 91누9848-3 — hold-out(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s20] 원문: "증여신고의 해태에 정당한 사유가 있다고 볼 수는 없으니"

**미증명** (rule_gap): 다툼: 국세청장 회신을 비과세 회신으로 믿은 것이 정당한 사유인가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. "귀책사유가 있다"(s14·s20)와 정당한 사유 부정은 평가 판단이고, 귀책사유가 있으면 정당한 사유가 없다는 법리는 가산세에 관해 적혀 있지 않다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "소정 신고기한 내에 증여신고를 하지 아니한" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C91Nu9848
