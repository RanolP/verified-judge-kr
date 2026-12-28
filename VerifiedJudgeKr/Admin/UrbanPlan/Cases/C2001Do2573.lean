import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2003-06-10 선고 2001도2573 (도시계획법위반)

원문: precedent-kr `형사/대법원/대법원_2003-06-10_2001도2573.md` (sha256 `ef6de2d674d1058f…`).
문장 대장: `docs/plan48/ledger/2001도2573.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2001Do2573

namespace I1

/-!
## 쟁점 2001도2573-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s14] 원문: "구 도시계획법 제4조 제1항 제1호에서 정한 토지의 형질변경에 해당한다고 할 것이다"

**미증명** (no_facts): 순환: 형질변경에 해당하는지를 다툰 사건이라 "원상회복이 어려울 정도로"라는 판단을 hardToRestore로 받으면 결론을 되풀이한다. 도시계획구역 안이라는 말(s10)과 허가를 받지 않았다는 말(s10·s13)은 공소사실을 옮긴 부분이라 전제로 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 도시계획법 제4조 제1항 제1호에서 정한 토지의 형질변경에 해당한다" -/
  f1 : w.law = some .old
  /-- [s14] 원문: "밭고랑을 메우는 정지작업을 하고 11t 트럭 15대 분의 많은 흙을 이 사건 토지 위에 덮어 성토를 한 다음" -/
  f2 : w.act = some .landform
  /-- [s14] 원문: "이 사건 토지 전체에 관하여 밭고랑을 메우는 정지작업을 하고 11t 트럭 15대 분의 많은 흙을 이 사건 토지 위에 덮어 성토를 한 다음 굴착기를 이용하여 평탄작업을 하였는데" -/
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

end VJK.Admin.UrbanPlan.Cases.C2001Do2573
