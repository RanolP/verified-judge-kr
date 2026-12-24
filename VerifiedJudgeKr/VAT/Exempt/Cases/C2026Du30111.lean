import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2026-07-16 선고 2026두30111 (법인세부과처분등취소)

원문: precedent-kr `세무/대법원/대법원_2026-07-16_2026두30111.md` (sha256 `5b792ef0f9f1da06…`).
문장 대장: `docs/vat26/ledger/2026두30111.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2026Du30111

namespace I1

/-!
## 쟁점 2026두30111-1 — 검증용(사후 검증)

법원의 결론: 면세 대상이 아니다
[s26] 원문: "원심의 판단에 상고이유 주장과 같이 부가가치세 면제 대상인 의료보건 용역의 범위"

이 판결이 스스로 세운 법리로 증명함: unqualifiedOperator
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "의료법인인 원고 명의로 개설된 의료기관이 실질적으로 비의료인인 소외인에 의해 개설ㆍ운영되었으므로" -/
  a1 : w.unqualifiedOpener = true

theorem holding (w : World) (ha : Assessments w) : ¬ MedicalExempt w := by
  simp [MedicalExempt, QualifiedSupplier, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    unqualifiedOpener := true }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2026Du30111
