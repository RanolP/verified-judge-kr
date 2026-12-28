import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2005-05-27 선고 2004도62 (부동산중개업법위반)

원문: precedent-kr `형사/대법원/대법원_2005-05-27_2004도62.md` (sha256 `8dec8c8986b6a474…`).
문장 대장: `docs/broker33/ledger/2004도62.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2004Do62

namespace I1

/-!
## 쟁점 2004도62-1 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s10] 원문: "피고인이 법정한도를 초과하여 수수료를 받은 행위를 유죄로 판단한 원심의 조치는 정당하고"

**미증명** (no_facts): 받은 수수료의 액수와 법정 한도액이 판결문에 없다. 한도를 넘었다는 것은 결론으로만 적혀 있다. 분양권이 중개대상물이라는 부분만 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 법정한도를 초과하여 수수료를 받은 행위" -/
  f1 : w.charge = some .overFee
  /-- [s7] 원문: "이 사건 아파트 분양권의 경우 동, 호수가 특정된 아파트 분양권" -/
  f2 : w.object = some .designatedUnit
  /-- [s7] 원문: "피고인이 매매를 중개한 이 사건 아파트 분양권" -/
  f3 : w.dealRole = some .intermediary
  /-- [s7] 원문: "피고인이 매매를 중개한 이 사건 아파트 분양권" -/
  f4 : w.stage = some .forming

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.charge = some .overFee ∧ ObjectOk w ∧ BrokerageAct w := by
  have ho := objectOk_of w hf.f2 (by simp [Obj.Covered])
  exact ⟨hf.f1, ho, brokerageAct_of_forming w ho hf.f3 hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004도62-2 — 보정용

법원의 결론: 금지행위에 해당한다(죄가 성립한다)
[s9] 원문: "거래가액이라 함은 당사자가 거래 당시 수수하게 되는 총 대금(즉, 통상적으로 계약금, 기 납부한 중도금, 프리미엄을 합한 금액일 것이다)을 거래가액이라고 보아야 할 것"

**미증명** (rule_gap): 분양권 매매의 거래가액은 총 분양대금이 아니라 실제 수수하는 대금이라는 법리와, 특정된 아파트 분양권에 조례의 일반주택 요율을 쓴다는 점이 규칙에 없다. 대금 액수도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "피고인이 법정한도를 초과하여 수수료를 받은 행위" -/
  f1 : w.charge = some .overFee
  /-- [s7] 원문: "이 사건 아파트 분양권의 경우 동, 호수가 특정된 아파트 분양권" -/
  f2 : w.object = some .designatedUnit
  /-- [s7] 원문: "피고인이 매매를 중개한 이 사건 아파트 분양권" -/
  f3 : w.dealRole = some .intermediary
  /-- [s7] 원문: "피고인이 매매를 중개한 이 사건 아파트 분양권" -/
  f4 : w.stage = some .forming

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := some .overFee
    object := some .designatedUnit
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2004Do62
