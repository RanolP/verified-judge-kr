import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2001-07-13 선고 99두11615 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-07-13_99두11615.md` (sha256 `29144749f673d753…`).
문장 대장: `docs/vat17/ledger/99두11615.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C99Du11615

namespace I1

/-!
## 쟁점 99두11615-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s10] 원문: "상고이유는 받아들일 수 없다."

**미증명** (rule_gap): 다툼은 공통매입세액 중 면세분을 어떤 비율(총공급가액 비율 / 유료·무료 주차 환산액 비율)로 안분하는가이다. 규칙은 안분 산식(시행령 제61조)을 담지 않는다. 면세사업에 쓰였다는 것만으로 결론을 증명하면 다툼과 무관한 증명이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 면세사업인 의료업과 과세사업인 주차장업에 공통으로 사용되어" -/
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

end VJK.VAT.InputTax.Cases.C99Du11615
