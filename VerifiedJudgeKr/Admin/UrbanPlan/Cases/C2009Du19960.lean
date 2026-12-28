import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2010-02-25 선고 2009두19960 (건축허가불허가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2010-02-25_2009두19960.md` (sha256 `064c05a817676b96…`).
문장 대장: `docs/plan48/ledger/2009두19960.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2009Du19960

namespace I1

/-!
## 쟁점 2009두19960-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s28] 원문: "그 지상에서의 건축을 목적으로 하는 토지의 형질변경에는 피고의 허가가 필요 없다 할 것이고"

**미증명** (vocab_gap): 순환: 다툰 점인 "조성이 완료된 기존 대지에 해당"을 onFinishedLot의 전제로 받지 않았다. 그 판단의 재료인 대지화 상태, 도로 노폭, 상·하수도 관로 매설(s27, s28)을 적을 어휘와 이를 잇는 규칙이 없다. 별도의 절토·성토·정지가 없다는 구절(extraGrading)도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "위 국토 관계 법령과 이 사건 운영지침에 비추어 볼 때" -/
  f1 : w.law = some .land
  /-- [s28] 원문: "그 지상에서의 건축을 목적으로 하는 토지의 형질변경" -/
  f2 : w.act = some .landform

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .landform }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2009두19960-2 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s48] 원문: "그 지상에서의 건축을 목적으로 하는 토지의 형질변경에는 피고의 허가가 필요하고"

**미증명** (no_facts): 형상의 변경과 원상회복이 어려운 상태를 말하는 구절이 없다(shapeChanged, hardToRestore). 순환: 다툰 점인 "조성이 완료된 기존 대지에 해당한다고 볼 수 없다"는 판단은 전제로 받지 않았다. 관로가 매설되지 않은 사실(s48)을 적을 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s54] 원문: "국토계획법령에 따르더라도 형질변경을 수반하는 나머지 원고들의 주택신축" -/
  f1 : w.law = some .land
  /-- [s54] 원문: "형질변경을 수반하는 나머지 원고들의 주택신축" -/
  f2 : w.act = some .landform

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .landform }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2009Du19960
