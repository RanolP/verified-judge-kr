import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2012-11-29 선고 2010두4810 (부가가치세가산세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-29_2010두4810.md` (sha256 `3ce51cdf39a8d426…`).
문장 대장: `docs/vat17/ledger/2010두4810.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2010Du4810

namespace I1

/-!
## 쟁점 2010두4810-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s13] 원문: "면세사업에 관련된 매입세액을 산출한 것은 정당하고"

**미증명** (rule_gap): 다툼은 공급가액이 없는 과세기간의 안분 방법(시행령 제61조 제4항)과 토지 관련 매입가액이 면세 관련 매입가액에 드는지다. 안분 산식이 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고의 이 사건 과세기간의 공통매입세액 중 면세사업에 관련된 매입세액" -/
  f1 : Use.exempt ∈ w.usedFor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ExemptUse w := by
  exact Or.inl hf.f1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedFor := [Use.exempt] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2010Du4810
