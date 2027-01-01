import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2013-05-09 선고 2011두5834 (부가가치세 부과처분 취소)

원문: precedent-kr `세무/대법원/대법원_2013-05-09_2011두5834.md` (sha256 `0d889f8dc5300c96…`).
문장 대장: `docs/vat26/ledger/2011두5834.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2011Du5834

namespace I1

/-!
## 쟁점 2011두5834-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s49] 원문: "부가가치세 면제 대상에 해당한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: jointOpening, qualifiedSubject
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s47] 원문: "원고 1이 의료법에 규정하는 안마사가 아닌 이상, 원고들이 공동으로 위 각 안마시술소를 개설하여" -/
  f1 : w.unqualifiedOpener = true
  /-- [s47] 원문: "개설하여 제공한 안마용역" -/
  f2 : w.activity = .massage

theorem holding (w : World) (hf : Findings w) : ¬ MedicalExempt w := by
  simp [MedicalExempt, QualifiedSupplier, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unqualifiedOpener := true
    activity := .massage }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2011Du5834
