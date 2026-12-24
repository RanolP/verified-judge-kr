import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2016-09-23 선고 2014두9912 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-09-23_2014두9912.md` (sha256 `4264400473905394…`).
문장 대장: `docs/nts48/ledger/2014두9912.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2014Du9912

namespace I1

/-!
## 쟁점 2014두9912-1 — 검증용(사후 검증)

법원의 결론: 가산세 부과가 적법하다(면제할 정당한 사유가 없다)
[s20] 원문: "정당한 사유가 있는 경우에 해당한다고 보기 어렵고"

**미증명** (rule_gap): 다툼: 가공 순환거래에 끼어든 납세자에게 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 법리(s9)는 "알지 못하였다는 사정만으로 쉽게 단정하여서는 안 된다"여서 정당한 사유 없음을 도출하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "물품의 공급 없이 수수된 것이었다" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Penalty.Cases.C2014Du9912
