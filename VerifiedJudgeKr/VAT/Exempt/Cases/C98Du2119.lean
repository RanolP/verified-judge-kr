import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2000-02-11 선고 98두2119 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2000-02-11_98두2119.md` (sha256 `2c57cd6cb43e89c2…`).
문장 대장: `docs/vat26/ledger/98두2119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C98Du2119

namespace I1

/-!
## 쟁점 98두2119-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s10] 원문: "기술사업 또는 이와 유사한 업을 영위하는 자에 해당한다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: designQualification
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 주장의 학력·경력자는 기술사에 미치지 못하는 특급기술자에 지나지 아니하여" -/
  f1 : w.technicalQualification = some false

theorem holding (w : World) (hf : Findings w) : ¬ QualifiedTechBusiness w := by
  simp [QualifiedTechBusiness, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    technicalQualification := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 98두2119-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s13] 원문: "기술용역 또는 기술지도용역에 해당되지 아니한다고 판단하였는바"

**미증명** (rule_gap): 조력·자문이 고도의 과학기술을 응용한 것이 아니라는 판단 하나가 곧 결론이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "주택재개발사업 시행에 대한 조력, 자문 등 관련업무에 관한 용역" -/
  f1 : w.activity = .technicalService

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ w.highTechApplied → ¬ IndividualTechService w := by
  intro h hs
  rcases hs.2.2.2 with ha | ⟨_, ht⟩
  · rw [hf.f1] at ha; cases ha
  · exact h ht

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .technicalService }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 98두2119-3 — 보정용

법원의 결론: 면세 대상이 아니다
[s15] 원문: "면세대상에 해당한다고 할 수 없다"

**미증명** (rule_gap): '학술·기술의 연구결과를 단순히 이용'한 것인지 연구용역인지가 곧 다툼이고 판단 하나가 결론이다. 상고심의 새 주장이라는 이유도 함께 들었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "주택재개발사업 시행에 대한 조력, 자문 등 관련업무에 관한 용역" -/
  f1 : w.activity = .technicalService

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .technicalService }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Exempt.Cases.C98Du2119
