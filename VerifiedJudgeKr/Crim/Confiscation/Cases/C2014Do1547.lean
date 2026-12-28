import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 2014-05-16 선고 2014도1547 (특정범죄가중처벌등에관한법률위반(뇌물)(인정된죄명:뇌물수수))

원문: precedent-kr `형사/대법원/대법원_2014-05-16_2014도1547.md` (sha256 `6731932ecd27ae1e…`).
문장 대장: `docs/confisc48/ledger/2014도1547.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C2014Do1547

namespace I1

/-!
## 쟁점 2014도1547-1 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 없다
[s19] 원문: "추징의 대상이 되는 것은 무상으로 대여받은 금품 그 자체가 아니라 위 금융이익 상당액이라고 봄이 상당하다"

이 판결이 스스로 세운 법리로 증명함: loan_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "형법 제134조에서 규정하고 있는 필요적 추징" -/
  f1 : w.basis = .bribe134
  /-- [s10] 원문: "차용금 1억 8,000만 원" -/
  f2 : w.asset = some .loanPrincipal

theorem holding (w : World) (hf : Findings w) : ¬ Collectible w := by
  simp [Collectible, ObjectOk, NotPrincipal, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .loanPrincipal }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2014도1547-2 — 보정용

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s21] 원문: "금융이익의 객관적 가액을 산정하는 것이 불가능하다고 하여 추징하지 아니한 원심판결에는 형법 제134조에서 규정하고 있는 필요적 추징에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"

**미증명** (no_facts): Collectible에는 추징액을 특정할 수 있다는 사실(quantifiable = some true)이 필요하다. 그런데 금융이익의 가액을 산정할 수 있는지가 바로 이 쟁점의 다툼이고, 판결문은 원심의 "산정하는 것이 불가능하다"는 판단이 틀렸다고만 할 뿐 변제기·이율·금액을 인정하지 않았다. 이 판단을 전제로 받으면 순환이다. 그 밖의 요건만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "형법 제134조에서 규정하고 있는 필요적 추징" -/
  f1 : w.basis = .bribe134
  /-- [s10] 원문: "금융이익 상당의 뇌물을 수수하였다" -/
  f2 : w.asset = some .benefit
  /-- [s10] 원문: "금융이익 상당의 뇌물을 수수하였다" -/
  f3 : w.link = some .bribeTaken
  /-- [s10] 원문: "범죄사실을 유죄로 인정한 제1심의 판단을 그대로 유지하되" -/
  f4 : w.crimeFact = some .convicted
  /-- [s10] 원문: "금융이익 상당의 뇌물" -/
  f5 : w.state = some .neverThing
  /-- [s10] 원문: "금융이익 상당의 뇌물을 수수하였다" -/
  f6 : w.side = some .taker
  /-- [s21] 원문: "피고인이 금품을 무이자로 차용함으로써 얻은 금융이익" -/
  f7 : w.flow = some .toDefendant

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ObjectOk w ∧ NexusOk w ∧ CannotConfiscate w ∧ Attributed w := by
  simp [ObjectOk, NotPrincipal, NexusOk, CannotConfiscate, Attributed, TakerKeeps, hf.f1, hf.f2, hf.f3, hf.f4, hf.f5, hf.f6, hf.f7]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    asset := some .benefit
    link := some .bribeTaken
    crimeFact := some .convicted
    state := some .neverThing
    side := some .taker
    flow := some .toDefendant }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.Confiscation.Cases.C2014Do1547
