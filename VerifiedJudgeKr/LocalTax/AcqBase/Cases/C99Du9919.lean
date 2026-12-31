import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2001-07-27 선고 99두9919 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-27_99두9919.md` (sha256 `b510b9219500d4f1…`).
원심: 서울고등법원 1999-08-12 선고 96구17778, precedent-kr `일반행정/하급심/서울고등법원_1999-08-12_96구17778.md` (sha256 `9fb81c24670946b8…`).
문장 대장: `docs/acq10/ledger/99두9919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C99Du9919

namespace I1

/-!
## 쟁점 99두9919-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s10] 원문: "지목변경에 의한 간주취득의 과세표준에 포함됨은 물론 중과세율이 적용된다고 한 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1994. 12. 22. 법률 제4794호로 개정되기 전의 것) 제105조 제5항, 제111조 제3항" -/
  f1 : w.lawBefore = some 4794
  /-- [m1] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제73조 제8항, 제82조" -/
  f2 : w.decreeBefore = some 14481
  /-- [s10] 원문: "지목변경에 의한 간주취득의 과세표준에 포함됨" -/
  f3 : w.cause = some .landChange
  /-- [원심 서울고등법원 1999-08-12 선고 96구17778 · a42] 원문: "위 입목구입 및 식재비에 대하여 이를 조경공사비로 보고 과세표준에 계상하여 중과세한 피고의 이 사건 처분"
  상급심이 수긍함: [s10] "과세표준에 포함됨은 물론 중과세율이 적용된다고 한 원심의 판단은 정당하고" -/
  f4 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 입목의 구입 및 식재비용이 골프장 조성에 들인 비용으로서 골프장용 토지의 취득을 위한 것이므로" -/
  a1 : w.forChange
  /-- [s11] 원문: "이 사건 입목을 그 지반인 토지와 구분하여 독립된 물건으로 하여 그 소유권을 공시하는 이른바 명인방법을 취한 것으로 볼 수는 없으므로" -/
  a2 : ¬ w.otherObject

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGrounded w := by
  exact ⟨hf.f4, .change, hf.f3, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4794
    decreeBefore := some 14481
    cause := some .landChange
    forChange := True
    costInBase := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 99두9919-2 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s14] 원문: "판단한 것은 정당하고"

**미증명** (no_facts): 판결문에 처분이 그 비용을 과세표준에 넣었다(costInBase)는 것을 말하는 문장이 없다. s14는 중과대상 해당 여부를 판단한 문장이고 처분의 과세표준 산입 내용은 적지 않았다. 도로·주차장 조성비용 등이 지목변경으로 증가한 가액에 든 비용이라는 포함 근거만 부분 증명했다. 카펫 등 비품(건축물 부합) 부분은 한 World에 비용 하나만 담을 수 있어 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(1994. 12. 22. 법률 제4794호로 개정되기 전의 것) 제105조 제5항, 제111조 제3항" -/
  f1 : w.lawBefore = some 4794
  /-- [m1] 원문: "구 지방세법시행령(1994. 12. 31. 대통령령 제14481호로 개정되기 전의 것) 제73조 제8항, 제82조" -/
  f2 : w.decreeBefore = some 14481
  /-- [s10] 원문: "지목변경에 의한 간주취득의 과세표준에 포함됨" -/
  f3 : w.cause = some .landChange

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "이 사건 도로 및 주차장의 조성비용, 체육시설금 21,906,773원, 개업비용 중 62,251,670원 부분 등이 골프장 조성에 들인 비용으로서 간주취득에 따른 취득세 중과대상에 해당하고" -/
  a1 : w.forChange

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGroundMet w .change := by
  exact ⟨hf.f3, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4794
    decreeBefore := some 14481
    cause := some .landChange
    forChange := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.LocalTax.AcqBase.Cases.C99Du9919
