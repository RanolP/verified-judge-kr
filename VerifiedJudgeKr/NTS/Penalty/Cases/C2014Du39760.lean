import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2016-10-13 선고 2014두39760 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-10-13_2014두39760.md` (sha256 `9f0150e1d7634db6…`).
문장 대장: `docs/nts48/ledger/2014두39760.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2014Du39760

namespace I1

/-!
## 쟁점 2014두39760-1 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s25] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 된다"

**미증명** (rule_gap): 다툼: 사기적 가공거래에 속아 세금계산서를 수수한 납세자에게 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 "알지 못하였고 의심할 수 있는 상황에 있지도 않았다"(s24)를 정당한 사유로 잇는 것은 이 사건 판단이다. 2014두9912의 법리는 알지 못한 사정만으로는 부족하다고 할 뿐 의심할 수 없으면 면제된다고 하지 않는다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "세금계산서불성실가산세 75,379,588원" -/
  f1 : w.reportedShort = true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014두39760-2 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s25] 원문: "원심의 위와 같은 판단은 정당한 것으로 수긍이 된다"

**미증명** (rule_gap): 다툼: 사기적 가공거래에 속아 세금계산서를 수수한 납세자에게 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 원심의 "알지 못하였고 의심할 수 있는 상황에 있지도 않았다"(s24)를 정당한 사유로 잇는 것은 이 사건 판단이다. 2014두9912의 법리는 알지 못한 사정만으로는 부족하다고 할 뿐 의심할 수 없으면 면제된다고 하지 않는다.
-/

end I2

end VJK.NTS.Penalty.Cases.C2014Du39760
