import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 1995-09-29 선고 95누7376 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-09-29_95누7376.md` (sha256 `9039b18872ac7ed2…`).
문장 대장: `docs/vat26/ledger/95누7376.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C95Nu7376

namespace I1

/-!
## 쟁점 95누7376-1 — hold-out(사후 검증)

법원의 결론: 면세 대상이 아니다
[s9] 원문: "면세대상이 되는 인적 용역에 해당한다고 볼 수 없다고 판단하였는 바"

이 판결이 스스로 세운 법리로 증명함: designQualification
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "토목설계용역을 공급하여 온" -/
  f1 : w.activity = .engineeringDesign
  /-- [s9] 원문: "법률상 요구되는 자격이나 기능을 갖추지 아니한 채" -/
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

end VJK.VAT.Exempt.Cases.C95Nu7376
