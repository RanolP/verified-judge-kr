import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2008-06-12 선고 2007두23255 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-06-12_2007두23255.md` (sha256 `a4f04c261372b015…`).
문장 대장: `docs/vat26/ledger/2007두23255.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2007Du23255

namespace I1

/-!
## 쟁점 2007두23255-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s10] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: facilityApproval
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "교육시설관련법에 따른 허가나 인가를 받지 않은" -/
  f1 : w.facilityLawApproval = some false

theorem holding (w : World) (hf : Findings w) : w.lifelongEducationBody ≠ some true → ¬ EducationExempt w := by
  intro hl
  simp [EducationExempt, hf.f1, hl]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    facilityLawApproval := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두23255-2 — 보정용

법원의 결론: 면세 대상이 아니다
[s12] 원문: "면세대상 용역의 공급에 해당하지 아니한다고 판단하였는바"

**미증명** (no_facts): 공익단체·실비 요건에 대해 '볼 수 없다'는 판단 문장만 있다. 빠진 사실: 용역의 원가와 대가의 관계(잉여 여부), 원고의 설립 목적.
-/

end I2

end VJK.VAT.Exempt.Cases.C2007Du23255
