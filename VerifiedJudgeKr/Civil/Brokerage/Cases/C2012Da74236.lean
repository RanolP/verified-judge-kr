import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2018-03-22 선고 2012다74236 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2018-03-22_2012다74236.md` (sha256 `e9acf95bdf89c219…`).
문장 대장: `docs/broker33/ledger/2012다74236.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Da74236

namespace I1

/-!
## 쟁점 2012다74236-1 — 검증용(사후 검증)

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s68] 원문: "소외 3의 변제에 의하여 피고의 손해배상책임에서 소멸되는 부분은 없다"

이 판결이 스스로 세운 법리로 증명함: partial_payment
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 아파트를 소외 2에게 임대하기로 하는 임대차계약을 체결" -/
  f1 : w.object = some .building
  /-- [s8] 원문: "개업공인중개사인 피고" -/
  f2 : w.defendant = some .broker
  /-- [s8] 원문: "개업공인중개사인 피고의 중개로" -/
  f3 : w.dealRole = some .intermediary
  /-- [s8] 원문: "피고의 중개보조원인 소외 3에게 위임하였다" -/
  f4 : w.actor = some .employee
  /-- [s10] 원문: "소외 3은 위 임대차보증금 잔금과 대출금상환수수료를 횡령하였다" -/
  f5 : w.misappropriated = some true
  /-- [s8] 원문: "제1심 원고인 소외 1은 개업공인중개사인 피고의 중개로 이 사건 아파트를 소외 2에게 임대하기로 하는 임대차계약을 체결" -/
  f6 : w.victim = some .party
  /-- [s12] 원문: "소외 3은 자신의 불법행위로 인하여 원고가 입은 전체 손해액 218,432,332원" -/
  f7 : w.largerDebt = some 218432332
  /-- [s12] 원문: "과실상계에 의하여 그중 50%인 109,216,166원에 대하여만 손해배상책임을 부담한다" -/
  f8 : w.smallerDebt = some 109216166
  /-- [s11] 원문: "임대차보증금 잔금 중 97,222,343원을 변제하였다" -/
  f9 : w.paidByLarger = some 97222343

theorem holding (w : World) (hf : Findings w) : SmallerReduction w 0 := by
  exact ⟨hf.f2, hf.f4, 218432332, 109216166, 97222343, hf.f7, hf.f8, hf.f9, by decide, by decide, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    defendant := some .broker
    dealRole := some .intermediary
    actor := some .employee
    misappropriated := some true
    victim := some .party
    largerDebt := some 218432332
    smallerDebt := some 109216166
    paidByLarger := some 97222343 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2012Da74236
