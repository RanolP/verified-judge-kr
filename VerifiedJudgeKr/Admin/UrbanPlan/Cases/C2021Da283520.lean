import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 2022-03-17 선고 2021다283520 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2022-03-17_2021다283520.md` (sha256 `8eaaffd94ee15073…`).
문장 대장: `docs/plan48/ledger/2021다283520.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C2021Da283520

namespace I1

/-!
## 쟁점 2021다283520-1 — 검증용(사후 검증)

법원의 결론: 도시계획시설사업의 시행자다
[s22] 원문: "대외적으로는 여전히 원고만이 이 사건 도시계획시설사업의 시행자일 뿐이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "시행자를 김해시장에서 원고로 변경하여 지정하는 내용의" -/
  f1 : w.designated = some true

theorem holding (w : World) (hf : Findings w) : Implementer w := by
  exact Or.inr hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    designated := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2021다283520-2 — 검증용(사후 검증)

법원의 결론: 도시계획시설사업의 시행자가 아니다
[s22] 원문: "대외적으로는 여전히 원고만이 이 사건 도시계획시설사업의 시행자일 뿐이다"

**미증명** (rule_gap): 순환: 김해시장이 스스로 시행하는 행정청인지가 다툰 점이고 s22는 그 결론이라 `selfExecuting = some false`로 받지 않았다. 다른 사람으로 변경지정되면 종전 시행자가 지위를 잃는다는 규칙이 없다.
-/

end I2

end VJK.Admin.UrbanPlan.Cases.C2021Da283520
