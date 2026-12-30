import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2025-09-11 선고 2024두49933 (이행명령처분취소[「국토의 계획 및 이용에 관한 법률」 제135조에 따라 사업시행자 지위를 승계하는지 문제된 사건])

원문: precedent-kr `일반행정/대법원/대법원_2025-09-11_2024두49933.md` (sha256 `f26a3058ce2d38b9…`).
문장 대장: `docs/plan48/ledger/2024두49933.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2024Du49933

namespace I1

/-!
## 쟁점 2024두49933-1 — 보정용

법원의 결론: 도시계획시설사업의 시행자가 아니다
[s31] 원문: "원고들이 국토계획법 제135조 제1항 제1호에 따라 소외 회사가 가지는 이 사건 사업의 사업시행자 지위를 승계하였다고 볼 수 없다"

**미증명** (no_facts): 원고들이 스스로 시행하는 행정청이 아니라는 구절이 없어 `selfExecuting = some false`를 둘 수 없다. 지정받지 않았다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s31] 원문: "피고로부터 별도로 사업시행자(변경)지정처분을 받은 바 없는 이상" -/
  f1 : w.designated = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.designated = some true := by
  simp [hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    designated := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C2024Du49933
