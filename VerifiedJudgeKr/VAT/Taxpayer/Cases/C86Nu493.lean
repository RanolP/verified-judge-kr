import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1986-09-23 선고 86누493 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1986-09-23_86누493.md` (sha256 `524ed0142e07848e…`).
문장 대장: `docs/vat3/ledger/86누493.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C86Nu493

namespace I1

/-!
## 쟁점 86누493-1 — hold-out(사후 검증)

법원의 결론: 그 전제가 틀려 처분(의 그 부분)이 위법하다
[s12] 원문: "원고 박철홍에 대한 이 사건 부가가치세부과처분은 위법하다고 판시하고 있는바"

**미증명** (rule_gap): 가족의 가계를 유지하기 위한 임대는 사업상 공급이 아니라는 일반 규칙이 조문·법리에 없다. "사업상의 목적이 아니"라는 판단은 다툼의 답 자체다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고들의 위 함을훈에 대한 위 대지 및 건물의 임대용역의 공급은" -/
  f1 : w.supplier = some .subject

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "사업상의 목적에서가 아니라" -/
  a1 : ¬ w.businessPurpose

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C86Nu493
