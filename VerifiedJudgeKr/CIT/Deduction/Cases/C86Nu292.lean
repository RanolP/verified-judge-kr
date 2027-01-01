import VerifiedJudgeKr.CIT.Deduction.Rules

/-!
# 대법원 1987-07-07 선고 86누292 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1987-07-07_86누292.md` (sha256 `dbbf7e02d695aeb5…`).
문장 대장: `docs/cit19/ledger/86누292.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Deduction.Cases.C86Nu292

namespace I1

/-!
## 쟁점 86누292-1 — hold-out(사후 검증)

법원의 결론: 손금에 산입한다
[s10] 원문: "주식의 취득원가에 대한 법리를 오해하여 판결에 영향을 미친 위법을 범하였다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: deferred_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "거치기간과 분납기간 동안 관광진흥자금 은행대출금리를 적용한 이자 상당액을 가산 지급하기로 특약을 한 사실" -/
  f1 : w.deferredPaymentInterest = true
  /-- [s8] 원문: "원고가 소외 회사들에게 판시와 같은 위 약정이자 상당액을 각 지급한 사실" -/
  f2 : w.paid = some true

theorem holding (w : World) (hf : Findings w) : w.specialCircumstance ≠ some true → Deductible w := by
  intro hs
  exact .deferredInterest hf.f1 hf.f2 hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    deferredPaymentInterest := true
    paid := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Deduction.Cases.C86Nu292
