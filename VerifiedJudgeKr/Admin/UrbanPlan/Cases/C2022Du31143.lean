import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2023-09-21 선고 2022두31143 (건축신고수리처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2023-09-21_2022두31143.md` (sha256 `f8ba828383cad92e…`).
문장 대장: `docs/plan48/ledger/2022두31143.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2022Du31143

namespace I1

/-!
## 쟁점 2022두31143-1 — 검증용(사후 검증)

법원의 결론: 개발행위(형질변경 등) 허가를 받아야 하는 행위다
[s19] 원문: "국토계획법상 토지형질변경허가를 받아야 한다고 판단하였다"

**미증명** (no_facts): 원상회복이 어려운 상태라고 본 구절이 없다(hardToRestore). s17은 "외형이 실질적으로 변경"된다고만 한다. 다툰 점인 기존 대지 굴착 면제에 들지 않는다는 판단은 순환이라 받지 않았다. 50센티미터 이내의 절토·성토가 아니라는 것만 사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "국토계획법상 토지형질변경허가" -/
  f1 : w.law = some .land
  /-- [s19] 원문: "성토 및 4m 깊이의 절토" -/
  f2 : w.act = some .landform
  /-- [s19] 원문: "경사가 있는 이 사건 토지 위에 우사를 건축하기 위해 그 토지를 수평으로 조성하는 과정에서 최대 1,211mm 높이의 성토 및 4m 깊이의 절토" -/
  f3 : w.shapeChanged = some true
  /-- [s19] 원문: "4m 깊이의 절토" -/
  f4 : w.cutCm = some 400
  /-- [s19] 원문: "그 토지를 수평으로 조성하는 과정에서 최대 1,211mm 높이의 성토 및 4m 깊이의 절토" -/
  f5 : w.extraGrading = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ LotExempt w ∧ ¬ MinorCut w := by
  refine ⟨fun h => absurd (hf.f5.symm.trans h.2.2) (by decide), ?_⟩
  rintro ⟨_, _, ⟨h, h1, h2⟩, _⟩
  rw [hf.f4] at h1
  cases h1
  exact absurd h2 (by decide)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .land
    act := some .landform
    shapeChanged := some true
    cutCm := some 400
    extraGrading := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2022Du31143
