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

theorem holding (w : World) (hf : Findings w) : Designated w := by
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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "시행자를 김해시장에서 원고로 변경하여 지정하는 내용의 ‘김해도시계획시설(도로: 대1-2호선) 사업 사업시행자 변경지정’을 고시하였다" -/
  f1 : w.movedToOther = some true
  /-- [s20] 원문: "이 사건 도로계획시설사업의 시행자가 누구인지와는 관련이 없는 내용의 고시이고, 그 내용 자체에 사업시행자는 변경이 없음을 전제로 하고 있다" -/
  f2 : w.laterRedesignation = some false

theorem holding (w : World) (hf : Findings w) : StatusMovedAway w := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    movedToOther := some true
    laterRedesignation := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Admin.UrbanPlan.Cases.C2021Da283520
