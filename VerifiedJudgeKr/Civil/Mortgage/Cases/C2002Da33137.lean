import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2002-10-11 선고 2002다33137 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2002-10-11_2002다33137.md` (sha256 `5cfbc0380496b0cf…`).
문장 대장: `docs/mort360/ledger/2002다33137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2002Da33137

namespace I1

/-!
## 쟁점 2002다33137-1 — 보정용

법원의 결론: 배당받은 다른 채권자에게 부당이득을 구할 수 없다
[s9] 원문: "피고에 대하여 그 금원을 부당이득으로서 반환청구할 수 없다고 판단한 것은 수긍이 되고"

**미증명** (no_facts): 피고가 배당·추심으로 돈을 받은 다른 채권자라는 사실(recipient)의 구절이 없다. s9는 "그 판시와 같은 절차에 의해 공탁금을 출급받았다고 하더라도"라는 양보절로만 말하고 피고의 지위를 적지 않는다. 우선변제권 상실도 다툰 결론에 이르는 규칙 술어라서 판단 전제로 받지 않았다(순환).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "원고의 근저당권의 목적물로 되어 있던 소외인의 토지 지분이 수용되어 이에 관한 보상금이 변제공탁되었는데" -/
  f1 : w.fund = some .expropriation
  /-- [s9] 원문: "원고가 이에 관하여 저당권자로서 물상대위권을 전혀 행사하지 아니한" -/
  f2 : w.exercise = some .notExercised

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : FundCovered w ∧ ¬ Exercised w := by
  refine ⟨⟨.expropriation, hf.f1, trivial⟩, ?_⟩
  rintro (h | h) <;> simp [hf.f2] at h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fund := some .expropriation
    exercise := some .notExercised }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Mortgage.Cases.C2002Da33137
