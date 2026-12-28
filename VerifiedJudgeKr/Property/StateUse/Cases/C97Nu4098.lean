import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2000-01-28 선고 97누4098 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2000-01-28_97누4098.md` (sha256 `52a282eb31d3f321…`).
문장 대장: `docs/stateprop72/ledger/97누4098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C97Nu4098

namespace I1

/-!
## 쟁점 97누4098-1 — 검증용(사후 검증)

법원의 결론: 재량이 없는 기속행위다
[s10] 원문: "변상금의 부과는 위 법 규정에 의하여 불가피한 것이고"

이 판결이 스스로 세운 법리로 증명함: levy_mandatory
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state
  /-- [s11] 원문: "이 사건 변상금부과처분" -/
  f2 : w.act = some .levySurcharge

theorem holding (w : World) (hf : Findings w) : Mandatory w := by
  exact ⟨Or.inl hf.f1, hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .levySurcharge }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누4098-2 — 검증용(사후 검증)

법원의 결론: 재산가액을 평가한 상태의 기준이 그르다
[s14] 원문: "원심판결은 위와 같은 취지에 따른 것으로 정당하고"

**미증명** (no_facts): 피고가 부과할 때 재산가액을 어느 상태로 평가했는지(valuedOn)와 재산가액을 정한 때(valuedDate)를 말하는 구절이 대법원 판결문에 없다. 점유를 시작한 뒤 소유자가 그대로인지(ownerChanged)를 말하는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "국유재산법 제51조 제1항" -/
  f1 : w.regime = .state

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Property.StateUse.Cases.C97Nu4098
