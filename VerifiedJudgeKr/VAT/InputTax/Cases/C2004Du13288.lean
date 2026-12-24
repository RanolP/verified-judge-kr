import VerifiedJudgeKr.VAT.InputTax.Rules

/-!
# 대법원 2006-10-27 선고 2004두13288 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-10-27_2004두13288.md` (sha256 `739df1d14d8b55bb…`).
문장 대장: `docs/vat17/ledger/2004두13288.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.InputTax.Cases.C2004Du13288

namespace I1

/-!
## 쟁점 2004두13288-1 — 보정용

법원의 결론: 매입세액을 공제하지 않는다
[s11] 원문: "원심의 이러한 사실인정 및 판단은 정당하여 수긍할 수 있고"

**미증명** (rule_gap): 다툼은 카지노 도박수입이 과세대상이 아닌지(그래서 비과세사업 겸영인지)와 공통매입세액 안분 산식이다. 규칙은 과세대상 판정과 안분 산식을 담지 않는다. 비과세사업이라는 판단을 전제로 받아 증명하면 다툼의 성격 규정을 받는 순환이다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "이 사건 매입세액은 그 전체가 과세사업과 비과세사업에 공통으로 사용되어" -/
  a1 : Use.nonTaxable ∈ w.usedFor

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (ha : Assessments w) : ExemptUse w := by
  exact Or.inr ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    usedFor := [Use.nonTaxable] }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.InputTax.Cases.C2004Du13288
