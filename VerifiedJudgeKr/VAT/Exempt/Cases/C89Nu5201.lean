import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1990-06-08 선고 89누5201 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1990-06-08_89누5201.md` (sha256 `df0ce6d0254538b7…`).
문장 대장: `docs/vat26/ledger/89누5201.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C89Nu5201

namespace I1

/-!
## 쟁점 89누5201-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이다
[s15] 원문: "원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: foreignTechIncluded
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "미국법률에 의하여 설립되고 국내에 지점을 두고 있는 법인" -/
  f1 : w.foreignTechCorporation = true
  /-- [s9] 원문: "과학기술처장관의 기술도입승인을 얻어" -/
  f2 : w.scienceMinisterApproval = true
  /-- [s9] 원문: "위 한국전력공사에 기술용역을 제공하고" -/
  f3 : w.activity = .technicalService
  /-- [s9] 원문: "1982.7.20. 과학기술처장관의 기술도입승인을 얻어 그해 12.1.부터" -/
  f4 : ∃ d, w.serviceStartDate = some d ∧ d < 19990101

theorem holding (w : World) (hf : Findings w) : Exempt w := by
  have hs : ∃ d, StartDate w = some d ∧ d < 19990101 := by
    obtain ⟨d, hd, hl⟩ := hf.f4
    exact ⟨d, by simp [StartDate, hd], hl⟩
  have h : ForeignTechExempt w := ⟨hf.f3, hf.f1, hf.f2, hs⟩
  simp [Exempt, MainExempt, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    foreignTechCorporation := true
    scienceMinisterApproval := true
    activity := .technicalService
    serviceStartDate := some 19821201 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C89Nu5201
