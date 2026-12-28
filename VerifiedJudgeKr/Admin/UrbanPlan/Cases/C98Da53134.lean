import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1999-05-25 선고 98다53134 (소유권이전등기말소)

원문: precedent-kr `민사/대법원/대법원_1999-05-25_98다53134.md` (sha256 `f1c97ce52a682648…`).
문장 대장: `docs/plan48/ledger/98다53134.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C98Da53134

namespace I1

/-!
## 쟁점 98다53134-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s10] 원문: "건축을 위하여는 형질변경이 필요한 토지였다고 보아야 할 것이다"

**미증명** (no_facts): 도시계획구역 안이라는 구절(inPlanArea)과 원상회복이 어려운 상태라는 구절(hardToRestore)이 없다. 다툰 점인 "조성이 완료된 기존 대지에 해당한다고 할 수 없다"는 판단은 순환이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "도시계획법 제4조 제1항 소정의 형질변경" -/
  f1 : w.law = some .old
  /-- [s10] 원문: "원고가 형질변경행위허가를 받아서 하는 공사 내용에는 절토, 성토, 터파기 등이 들어 있으며" -/
  f2 : w.act = some .landform

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    act := some .landform }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C98Da53134
