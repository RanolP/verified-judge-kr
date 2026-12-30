import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1992-11-27 선고 92도1477 (도시계획법위반)

원문: precedent-kr `형사/대법원/대법원_1992-11-27_92도1477.md` (sha256 `28bd38ec51fb1b4d…`).
문장 대장: `docs/plan48/ledger/92도1477.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C92Do1477

namespace I1

/-!
## 쟁점 92도1477-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s14] 원문: "이 사건 성토행위를 함에는 관할관청의 허가를 받아야 한다고 할 것이며"

**미증명** (no_facts): 원상회복이 어려운 상태(hardToRestore)와 도시계획구역 안의 토지라는 것을 말하는 구절이 없다. 이 판결은 외형상 사실상 변경시키면 족하다고만 하고 원상회복의 어려움은 따지지 않았다. 경미한 형질변경(옛 시행규칙 제8조 제12호)이 아니라는 판단에 맞는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "도시계획법 제4조 제1항단서, 같은법시행령 제20조 제1항 제2호" -/
  f1 : w.law = some .old
  /-- [s13] 원문: "이 사건 토지에 대하여 새로이 0.6내지 1미터 가량의 성토를 하였고" -/
  f2 : w.act = some .landform
  /-- [s13] 원문: "이 사건 토지의 외부적 형상을 변경시킨 행위이고" -/
  f3 : w.shapeChanged = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    act := some .landform
    shapeChanged := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 92도1477-2 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s18] 원문: "다시 농경지조성공사와 같은 토지형질변경행위를 하기 위하여는 별도로 허가를 받아야 할 것이라는 전제하에"

**미증명** (rule_gap): 앞선 허가가 준공검사로 끝나면 다시 하는 형질변경에는 별도 허가가 필요하다는 법리가 규칙에 없다. 순환: "피고인들에 대하여도 허가가 있은 것이라고 볼 수 없다"는 다툰 점에 대한 판단이라 permitted = some false로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "도시계획법 제4조 제1항단서, 같은법시행령 제20조 제1항 제2호" -/
  f1 : w.law = some .old
  /-- [s13] 원문: "이 사건 토지에 대하여 새로이 0.6내지 1미터 가량의 성토를 하였고" -/
  f2 : w.act = some .landform
  /-- [s13] 원문: "이 사건 토지의 외부적 형상을 변경시킨 행위이고" -/
  f3 : w.shapeChanged = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    act := some .landform
    shapeChanged := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C92Do1477
