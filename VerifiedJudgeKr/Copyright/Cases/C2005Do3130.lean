import VerifiedJudgeKr.Copyright.Rules

/-!
# 대법원 2006-12-08 선고 2005도3130 (저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2006-12-08_2005도3130.md` (sha256 `04dc9c78ce8ff6f3…`).
문장 대장: `docs/copyright/ledger/2005도3130.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Copyright.Ledger.Cases.C2005Do3130

namespace I1

/-!
## 쟁점 2005도3130-1 — 보정용

법원의 결론: 침해 아님(무죄·책임 부정 방향)
[s11] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): 다툼은 음식점 내부 사진의 창작성이다. "충실히 촬영한 것으로서 누가 찍어도 비슷한 결과"는 창작성 결론의 정의 문구라 전제로 받지 않는다. 그 밖의 촬영 사정(원자 사실)이 없다. 빠진 사실: 촬영 구도·조명·시점 등 촬영 사정.
-/

end I1

namespace I2

/-!
## 쟁점 2005도3130-2 — 보정용

법원의 결론: 저작물 인정(그 밖의 요건은 판단 안 함)
[s18] 원문: "촬영자의 개성과 창조성이 있다고 볼 수 있다"

**미증명** (rule_gap): [s7]은 촬영 과정에 "개성과 창조성이 있으면" 저작물이라고만 한다. 시간대·각도를 골랐다는 사실만으로 창작성이 생긴다는 법리는 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "저녁 해와 바다가 동시에 보이는 시간대와 각도를 선택하여 촬영하고" -/
  f1 : w.photographerChoseTimeAngle

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    photographerChoseTimeAngle := True }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Copyright.Ledger.Cases.C2005Do3130
