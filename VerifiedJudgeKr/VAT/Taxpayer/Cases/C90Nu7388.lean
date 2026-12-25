import VerifiedJudgeKr.VAT.Taxpayer.Rules

/-!
# 대법원 1991-04-09 선고 90누7388 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-04-09_90누7388.md` (sha256 `23e35a6cac9d52eb…`).
문장 대장: `docs/vat3/ledger/90누7388.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Taxpayer.Cases.C90Nu7388

namespace I1

/-!
## 쟁점 90누7388-1 — hold-out(사후 검증)

법원의 결론: 납세의무자(사업자) 해당 여부에 관한 처분의 전제가 맞다
[s7] 원문: "원심의 증거판단과 사실인정은 적정한 것으로 인정되며"

**미증명** (rule_gap): 법원은 사업형태를 갖추지 않고 2회만 매도했어도 사업자라고 했다. 정의 법리(사업형태+계속적 의사)로는 닿지 않고, 물품의 전문성·양·대금에서 사업성을 인정하는 일반 법리가 판결에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "두 차례에 걸쳐 광학렌즈 및 부품, 기계장치 등을 각 대금 2,700,000,000원과 384,282,175원에 매도한" -/
  f1 : w.supplier = some .subject

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "사업형태를 갖추고 있지 아니하며" -/
  a1 : ¬ w.bizForm

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    supplier := some .subject }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Taxpayer.Cases.C90Nu7388
