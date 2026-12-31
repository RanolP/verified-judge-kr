import VerifiedJudgeKr.Civil.ShareholderMeeting.Rules

/-!
# 대법원 1992-08-14 선고 91다45141 (주주총회결의무효확인등)

원문: precedent-kr `민사/대법원/대법원_1992-08-14_91다45141.md` (sha256 `0cd635b394ffb9a8…`).
문장 대장: `docs/shmeet376/ledger/91다45141.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.ShareholderMeeting.Cases.C91Da45141

namespace I1

/-!
## 쟁점 91다45141-1 — hold-out(사후 검증)

법원의 결론: 이 영역의 조문이 아니라 다른 법리로 정해졌다
[s18] 원문: "그 대표이사로서의 권리의무를 계속 보유하고 있다는 이유로 부존재확인을 구하는 것은 신의성실의 원칙에 반한다고 하여야 할 것이다"

**미증명** (rule_gap): 사임한 이사가 제386조로 권리의무를 보유하면 후임 선임 결의의 부존재확인을 구할 이익이 있으나, 주식 전부를 넘기고 이의하지 않기로 한 원고의 청구는 신의칙에 반한다고 하여 정해졌다. 규칙은 제386조의 지위와 신의칙을 담고 있지 않다.
-/

end I1

namespace I2

/-!
## 쟁점 91다45141-2 — hold-out(사후 검증)

법원의 결론: 결의를 다투는 소가 부적법하거나 기간이 지났다
[s19] 원문: "이러한 채권자의 지위만 가지고 이 사건 주주총회결의나 이사회결의의 부존재확인을 구할 소의이익이 있다고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: creditor_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s19] 원문: "피고회사에 대하여 구상금채권을 보유하고 있는 사실은 인정되나" -/
  f1 : w.plaintiff = some .creditor
  /-- [s19] 원문: "이러한 채권자의 지위만 가지고 이 사건 주주총회결의나 이사회결의의 부존재확인을 구할 소의이익" -/
  f2 : w.claimsAs = some [.creditor]
  /-- [s20] 원문: "어떠한 침해를 받았다는 주장과 입증이 없기 때문이다" -/
  f3 : w.effectPleaded = some false

theorem holding (w : World) (hf : Findings w) : ClaimFails w := by
  exact ⟨_, hf.f2, by simp, by simp [CapacityFails, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    plaintiff := some .creditor
    claimsAs := some [.creditor]
    effectPleaded := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.ShareholderMeeting.Cases.C91Da45141
