import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1995-10-12 선고 95누9815 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-12_95누9815.md` (sha256 `c8c60cdf35988de2…`).
문장 대장: `docs/vat26/ledger/95누9815.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu9815

namespace I1

/-!
## 쟁점 95누9815-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s9] 원문: "면세대상이 되는 인적용역에 해당한다고 할 수 없다고 판단하였는바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "건축설계업무 가운데 기본설계도면을 토대로 한 구체적인 실시도면(소방설계등)의 작성업무를 일부 하도급 받아" -/
  f1 : w.activity = .engineeringDesign
  /-- [s9] 원문: "아무런 자격을 갖지 아니한 채" -/
  f2 : w.technicalQualification = some false

theorem holding (w : World) (hf : Findings w) : ¬ QualifiedTechBusiness w := by
  simp [QualifiedTechBusiness, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .engineeringDesign
    technicalQualification := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C95Nu9815
