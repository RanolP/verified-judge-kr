import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1996-01-26 선고 95누15575 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-01-26_95누15575.md` (sha256 `aec583e0e7d62df5…`).
문장 대장: `docs/vat26/ledger/95누15575.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu15575

namespace I1

/-!
## 쟁점 95누15575-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s8] 원문: "부가가치세 면세대상이 되는 인적용역에 해당하지 아니한다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "전문기술업체로부터 하도급을 받아 금형설계업에 관한 용역을 제공하여 온" -/
  f1 : w.activity = .engineeringDesign
  /-- [s8] 원문: "설계 등에 관한 자격을 갖지 아니한 채" -/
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

end VJK.VAT.Exempt.Cases.C95Nu15575
