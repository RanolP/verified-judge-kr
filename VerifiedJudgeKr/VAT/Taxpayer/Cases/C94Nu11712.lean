import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1994-12-23 선고 94누11712 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1994-12-23_94누11712.md` (sha256 `3bfa9e21cd9226cd…`).
문장 대장: `docs/vat3/ledger/94누11712.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C94Nu11712

namespace I1

/-!
## 쟁점 94누11712-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s9] 원문: "원고는 부가가치세법 제2조 소정의 사업상 독립하여 용역을 공급하는 자에 해당된다고 판단한 다음"

**미증명** (rule_gap): 법원은 사업형태가 없고 종전 임대도 없지만 기간·면적·대가에 비추어 사업자라고 했다. 정의 법리(사업형태+계속적 의사)로는 닿지 않고, 그 사정들에서 사업성을 인정하는 일반 법리가 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "소외인(○○산업 대표)에게 임대하여" -/
  f1 : w.supplier = some .subject

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "부동산임대를 위한 별도의 사업장을 경영하고 있는 등 사업형태를 갖추고 있지는 아니하며" -/
  a1 : ¬ w.bizForm

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C94Nu11712
