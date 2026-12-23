import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 1991-05-28 선고 91누1943 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-28_91누1943.md` (sha256 `42de900cf4eb3721…`).
문장 대장: `docs/gift45/ledger/91누1943.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C91Nu1943

namespace I1

/-!
## 쟁점 91누1943-1 — hold-out(사후 검증)

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s9] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 되고"

이 판결이 스스로 세운 법리로 증명함: unilateral
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawAs = none
  /-- [s8] 원문: "원고 명의의 소유권이전등기는 원고의 의사와 관계없이 원고가 알지도 못하는 사이에 된 것인 사실" -/
  f3 : w.consent = some false
  /-- [s8] 원문: "이 사건 부동산에 관한 원고 명의의 소유권이전등기" -/
  f4 : w.record = .landRegistry
  /-- [s8] 원문: "이 사건 부동산" -/
  f5 : w.asset = .land ∨ w.asset = .building

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "소외인의 소유인 이 사건 부동산에 관한 원고 명의의 소유권이전등기" -/
  a1 : w.ownerDiffers

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Unilateral w := by
  exact hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    consent := some false
    record := .landRegistry
    asset := .land
    ownerDiffers := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.NomineeTrust.Cases.C91Nu1943
