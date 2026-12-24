import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1989-12-12 선고 89누4123 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-12-12_89누4123.md` (sha256 `4ee9c92f07d6bf62…`).
문장 대장: `docs/vat26/ledger/89누4123.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu4123

namespace I1

/-!
## 쟁점 89누4123-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s14] 원문: "이와 같은 취지의 원심판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: foreignTechIncluded
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이들 외국법인들이 각 해당국가의 법률에 의하여 설립된 기술분야 업무를 수행하는 법인이며" -/
  f1 : w.foreignTechCorporation = true
  /-- [s10] 원문: "원고는 과학기술처장관의 승인을 얻어 위 기술용역을 제공받는 것" -/
  f2 : w.scienceMinisterApproval = true
  /-- [s10] 원문: "원고는 과학기술처장관의 승인을 얻어 위 기술용역을 제공받는 것" -/
  f3 : w.activity = .technicalService

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : ForeignTechExempt w := ⟨hf.f3, hf.f1, hf.f2⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    foreignTechCorporation := true
    scienceMinisterApproval := true
    activity := .technicalService }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 89누4123-2 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s25] 원문: "이와 같은 취지의 원심판단도 정당하고"

이 판결이 스스로 세운 법리로 증명함: foreignTechIncluded
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이들 외국법인들이 각 해당국가의 법률에 의하여 설립된 기술분야 업무를 수행하는 법인이며" -/
  f1 : w.foreignTechCorporation = true
  /-- [s10] 원문: "원고는 과학기술처장관의 승인을 얻어 위 기술용역을 제공받는 것" -/
  f2 : w.scienceMinisterApproval = true
  /-- [s10] 원문: "원고는 과학기술처장관의 승인을 얻어 위 기술용역을 제공받는 것" -/
  f3 : w.activity = .technicalService

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have h : ForeignTechExempt w := ⟨hf.f3, hf.f1, hf.f2⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    foreignTechCorporation := true
    scienceMinisterApproval := true
    activity := .technicalService }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Exempt.Cases.C89Nu4123
