import VerifiedJudgeKr.PIT.Withholding.Rules

/-!
# 대법원 2011-05-26 선고 2008두9959 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2011-05-26_2008두9959.md` (sha256 `28aa8d0a61008942…`).
문장 대장: `docs/pit127/ledger/2008두9959.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Withholding.Cases.C2008Du9959

namespace I1

/-!
## 쟁점 2008두9959-1 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 적법하다
[s13] 원문: "원심의 이러한 판단은 정당하고"

**미증명** (rule_gap): 쟁점은 중계무역 외관의 거래가 실질은 자금차입인지(실질과세의 종합 판단)다. 그 성격 판단을 전제로 받으면 결론과 같아지므로 규칙을 만들지 않았다.
-/

end I1

namespace I2

/-!
## 쟁점 2008두9959-2 — 보정용

법원의 결론: 처분(또는 그 쟁점 부분)은 위법하다
[s16] 원문: "원심의 이러한 판단은 정당한 것으로 수긍할 수 있고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "원고가 실제로 지급한 유산스 이자에 원천징수세액 상당액을 가산하여 과세표준액을 정한" -/
  f1 : w.baseIncludesTaxGrossUp = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "원천징수세액을 공제한 후의 잔액을 지급하였다는 점을 인정할 증거가 없다" -/
  a1 : ¬ w.netPaymentProven

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BaseExceedsPayment w := by
  exact ⟨hf.f1, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    baseIncludesTaxGrossUp := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.Withholding.Cases.C2008Du9959
