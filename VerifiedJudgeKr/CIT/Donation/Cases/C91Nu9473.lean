import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1992-05-08 선고 91누9473 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-05-08_91누9473.md` (sha256 `6d327231f1edc3c2…`).
문장 대장: `docs/cit25/ledger/91누9473.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C91Nu9473

namespace I1

/-!
## 쟁점 91누9473-1 — hold-out(사후 검증)

법원의 결론: 처분이 그르다(쟁점 부분)
[s8] 원문: "원심판결의 위와 같은 사실인정과 판단은 모두 정당한 것으로 수긍이 가고"

이 판결이 스스로 세운 법리로 증명함: performance_pay
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "사전에 분양실적에 따라 분양점포의 층, 호수별로 평당 금 200,000원 내지 300,000원씩의 비율에 의한 금원을 영업판촉비 내지 알선수수료 명목으로 지급할 것을 약정하고 그 분양실적에 따라 위 소외인 등에게 위 각 금원을 지급한 사실" -/
  f1 : w.paidByAgreedPerformance = true

theorem holding (w : World) (hf : Findings w) : NotEntertainment w := by
  exact .performancePay hf.f1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    paidByAgreedPerformance := true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C91Nu9473
