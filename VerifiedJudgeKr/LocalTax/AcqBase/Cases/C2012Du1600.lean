import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2013-07-11 선고 2012두1600 (취득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2013-07-11_2012두1600.md` (sha256 `2c2fda4d9acf93ba…`).
문장 대장: `docs/acq10/ledger/2012두1600.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2012Du1600

namespace I1

/-!
## 쟁점 2012두1600-1 — 보정용

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s16] 원문: "이 사건 지하발전소에 대한 취득세의 과세표준이 되는 취득가격에는 이 사건 지하발전소 공사비뿐만 아니라 그에 부합되거나 부수된 이 사건 각 터널 공사비 역시 포함된다고 할 것이고"

이 판결이 스스로 세운 법리로 증명함: attached
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2008. 3. 21. 법률 제8974호로 개정되기 전의 것) 제111조 제5항 제3호" -/
  f1 : w.lawBefore = some 8974
  /-- [m1] 원문: "구 지방세법 시행령(2010. 1. 1. 대통령령 제21975호로 개정되기 전의 것) 제82조의3 제1항" -/
  f2 : w.decreeBefore = some 21975
  /-- [s17] 원문: "이 사건 지하발전소에 대한 취득가격에 이 사건 각 터널 공사비를 포함시켜 한 이 사건 처분" -/
  f3 : w.costInBase = some true
  /-- [s16] 원문: "원고가 이 사건 지하발전소를 신축하면서 이 사건 각 터널을 함께 설치한 이상" -/
  f4 : w.cause = some .construction

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "이 사건 각 터널은 이 사건 지하발전소에 부합되었거나 그에 부수되는 시설물에 해당한다고 봄이 타당하다" -/
  a1 : w.attachedFacility

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostGrounded w := by
  exact ⟨hf.f3, .attached, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8974
    decreeBefore := some 21975
    costInBase := some true
    cause := some .construction
    attachedFacility := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.AcqBase.Cases.C2012Du1600
