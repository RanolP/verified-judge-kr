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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "아무런 자격을 갖지 아니한 채" -/
  f2 : w.technicalQualification = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 용역을 설계용역이 아니라 그 보조용역으로 본 원심의 판단을 위와 같이 정당하다고 받아들이는" -/
  a1 : w.activity = .other

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ QualifiedTechBusiness w ∧ ¬ IndividualTechService w := by
  simp [QualifiedTechBusiness, IndividualTechService, hf.f2, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .other
    technicalQualification := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C95Nu9815
