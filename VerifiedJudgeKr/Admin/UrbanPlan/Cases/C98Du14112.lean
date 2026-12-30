import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1998-12-08 선고 98두14112 (원상회복계고처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1998-12-08_98두14112.md` (sha256 `c4e1443f149f6fe3…`).
문장 대장: `docs/plan48/ledger/98두14112.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C98Du14112

namespace I1

/-!
## 쟁점 98두14112-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s9] 원문: "원심의 이러한 조치는 수긍이 가고"

**미증명** (no_facts): 도시계획구역 안이라는 구절(inPlanArea. 자연녹지지역·개발제한구역이라고만 한다)과 원상회복이 어려운 상태라는 구절(hardToRestore)이 없다. 다툰 점인 "조성이 완료된 기존대지가 아니다"는 판단은 순환이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "도시계획법상 자연녹지지역 내의" -/
  f1 : w.law = some .old
  /-- [s9] 원문: "자연녹지지역 내의 개발제한구역에 속한 토지" -/
  f2 : w.zone = some .green
  /-- [s9] 원문: "이 사건 토지 전체에 대하여 정지작업을 하여 택지를 조성하고" -/
  f3 : w.act = some .landform
  /-- [s9] 원문: "이 사건 토지 전체에 대하여 정지작업을 하여 택지를 조성하고" -/
  f4 : w.shapeChanged = some true
  /-- [s9] 원문: "별도의 형질변경허가를 받지 아니한 채 행한 절토·굴토 및 성토 등의 정지작업" -/
  f5 : w.permitted = some false
  /-- [s9] 원문: "택지조성을 위하여 절토·굴착 및 성토 등 정지작업을 하고" -/
  f6 : w.extraGrading = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LotExempt w := by
  intro h
  exact absurd (hf.f6.symm.trans h.2.2) (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    zone := some .green
    act := some .landform
    shapeChanged := some true
    permitted := some false
    extraGrading := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C98Du14112
