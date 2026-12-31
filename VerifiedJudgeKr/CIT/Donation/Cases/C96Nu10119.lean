import VerifiedJudgeKr.CIT.Donation.Rules

/-!
# 대법원 1997-07-25 선고 96누10119 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-07-25_96누10119.md` (sha256 `e40b0055030af820…`).
문장 대장: `docs/cit25/ledger/96누10119.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Donation.Cases.C96Nu10119

namespace I1

/-!
## 쟁점 96누10119-1 — hold-out(사후 검증)

법원의 결론: 처분이 옳다(쟁점 부분)
[s17] 원문: "지정기부금에 해당하므로 이 중 손금산입 한도를 초과한 금원을 손금불산입하여 한 이 사건 처분은 적법하다고 한 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: insurer_fund_donation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "보험계약자 지분으로 처분하기로 하고 공익사업출연기금, 계약자특별배당금, 계약자배당안정화준비금으로 각각 1/3씩 배분한 후, 이 중 공익사업출연기금으로 계상한 금 39,100,000,000원에 대한 운용수익금" -/
  f1 : w.policyholderFundIncome = true
  /-- [s16] 원문: "공익사업재원으로 각 지급한 것" -/
  f2 : w.paidForPublicWork = true
  /-- [s16] 원문: "소외 사회복지법인 삼성생명재단에" -/
  f3 : w.recipientWelfareCorp = true

theorem holding (w : World) (hf : Findings w) : IsDesignated w := by
  exact .policyholderFund hf.f1 hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    policyholderFundIncome := true
    paidForPublicWork := true
    recipientWelfareCorp := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Donation.Cases.C96Nu10119
