import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1996-09-20 선고 96도1414 (도시계획법위반)

원문: precedent-kr `형사/대법원/대법원_1996-09-20_96도1414.md` (sha256 `e5e2eda55e24cfea…`).
문장 대장: `docs/plan48/ledger/96도1414.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C96Do1414

namespace I1

/-!
## 쟁점 96도1414-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s15] 원문: "같은 취지로 피고인들의 판시 범죄사실을 인정한 원심의 조치에 수긍이 가고"

**미증명** (rule_gap): 순환: 옛 법의 적치 기준에 드는지(oldStackCovered)가 다툰 점이고, 행위 사실은 "판시 범죄사실"로만 적혀 있다. 허가기간이 끝난 뒤의 계속 적치를 담는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 도시계획법상의 법령해석을 잘못하여 판결에 영향을 미친 위법이 없으므로" -/
  f1 : w.law = some .old

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C96Do1414
