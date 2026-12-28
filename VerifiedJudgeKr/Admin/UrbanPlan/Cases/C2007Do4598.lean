import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2008-05-08 선고 2007도4598 (국토의계획및이용에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2008-05-08_2007도4598.md` (sha256 `69457c15b7765442…`).
문장 대장: `docs/plan48/ledger/2007도4598.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2007Do4598

namespace I1

/-!
## 쟁점 2007도4598-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s8] 원문: "경작을 위한 토지의 형질변경에 해당하지 아니한다고 판단하였는바, 관계 법리와 기록에 비추어 살펴보면 원심의 조치는 정당하고"

**미증명** (no_facts): 원상회복이 어려운 상태(hardToRestore)를 말하는 구절이 없어 LandformChange가 서지 않는다. 순환: 다툰 점은 경작을 위한 형질변경인지인데, ¬ farmingProper를 받아 경작 예외가 없다고 하면 결론을 되풀이하므로 받지 않았다. 높이는 "1m 정도"라 정확한 값(cutCm)으로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "원심은 국토의 계획 및 이용에 관한 법률(이하 ‘국토법’이라고 한다) 제56조 제1항 제2호" -/
  f1 : w.law = some .land
  /-- [s8] 원문: "이 사건 유지를 1m 정도의 높이로 매립·성토하여" -/
  f2 : w.act = some .landform
  /-- [s8] 원문: "이 사건 유지를 1m 정도의 높이로 매립·성토하여 농지로 조성한 행위" -/
  f3 : w.shapeChanged = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .landform
    shapeChanged := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2007Do4598
