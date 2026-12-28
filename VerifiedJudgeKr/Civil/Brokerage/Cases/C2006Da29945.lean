import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2006-09-14 선고 2006다29945 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2006-09-14_2006다29945.md` (sha256 `76e23dc007c656cf…`).
문장 대장: `docs/broker33/ledger/2006다29945.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2006Da29945

namespace I1

/-!
## 쟁점 2006다29945-1 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s9] 원문: "이 사건 매매계약을 직접 중개한 피고 2와 그의 사용자이자 중개업자인 피고 1은 이러한 잘못으로 말미암아 원고들이 입은 재산상 손해를 배상할 책임이 있다"

이 판결이 스스로 세운 법리로 증명함: employee_own
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "중개보조원인 피고 2" -/
  f1 : w.defendant = some .employee
  /-- [s9] 원문: "이 사건 매매계약을 직접 중개한 피고 2" -/
  f2 : w.actor = some .employee
  /-- [s9] 원문: "소외인이 이 사건 각 부동산의 진정한 소유자인지 여부를 면밀히 조사하여야" -/
  f3 : w.item = some .rights
  /-- [s11] 원문: "이 사건 각 부동산을 매수 취득하기 위하여" -/
  f4 : w.clientSide = some .acquirer
  /-- [s9] 원문: "소외인이 이 사건 각 부동산의 진정한 소유자인지 여부를 면밀히 조사하여야 할 주의의무가 있다 할 것임에도, 이를 게을리 한 채 피고 1은 중개보조원인 피고 2에게 이 사건 매매계약의 중개 업무를 맡긴 채 퇴근하여 버리고, 피고 2는 소외인의 이름이 등기부등본에 기재된 소유자의 이름과 동일한 상황에서 소외인이 과거에 위 등기부등본에 기재된 ‘서울 동대문구 묵동’에서 살았었다고 말하는 것을 듣고는 섣불리 소외인을 이 사건 각 부동산의 소유자라고 믿고" -/
  f5 : w.investigated = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "이러한 잘못으로 말미암아 원고들이 입은 재산상 손해" -/
  a1 : w.damage
  /-- [s9] 원문: "이러한 잘못으로 말미암아 원고들이 입은 재산상 손해" -/
  a2 : w.causation

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : EmployeeLiable w := by
  exact ⟨hf.f1, hf.f2, Or.inr (Or.inl (Or.inl ⟨by simp [DutyItem, hf.f3], hf.f4, Or.inr hf.f5⟩)), ha.a1, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .employee
    actor := some .employee
    item := some .rights
    clientSide := some .acquirer
    investigated := some false
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006다29945-2 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s9] 원문: "그의 사용자이자 중개업자인 피고 1은 이러한 잘못으로 말미암아 원고들이 입은 재산상 손해를 배상할 책임이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "사용자이자 중개업자인 피고 1" -/
  f1 : w.defendant = some .broker
  /-- [s9] 원문: "이 사건 매매계약을 직접 중개한 피고 2" -/
  f2 : w.actor = some .employee
  /-- [s9] 원문: "이 사건 매매계약을 직접 중개한 피고 2" -/
  f3 : w.dealRole = some .intermediary
  /-- [s9] 원문: "이 사건 매매계약에 관한 중개행위를 한" -/
  f4 : w.stage = some .forming
  /-- [s11] 원문: "원고들이 입은 손해는 소외인을 이 사건 각 부동산의 진정한 소유자로 믿고 이 사건 각 부동산을 매수 취득하기 위하여 현실적으로 출연한 돈" -/
  f5 : w.victim = some .party
  /-- [s11] 원문: "이 사건 각 부동산을 매수 취득하기 위하여" -/
  f6 : w.clientSide = some .acquirer
  /-- [s9] 원문: "소외인이 이 사건 각 부동산의 진정한 소유자인지 여부를 면밀히 조사하여야" -/
  f7 : w.item = some .rights
  /-- [s9] 원문: "소외인이 이 사건 각 부동산의 진정한 소유자인지 여부를 면밀히 조사하여야 할 주의의무가 있다 할 것임에도, 이를 게을리 한 채 피고 1은 중개보조원인 피고 2에게 이 사건 매매계약의 중개 업무를 맡긴 채 퇴근하여 버리고, 피고 2는 소외인의 이름이 등기부등본에 기재된 소유자의 이름과 동일한 상황에서 소외인이 과거에 위 등기부등본에 기재된 ‘서울 동대문구 묵동’에서 살았었다고 말하는 것을 듣고는 섣불리 소외인을 이 사건 각 부동산의 소유자라고 믿고" -/
  f8 : w.investigated = some false
  /-- [s9] 원문: "이 사건 각 부동산 매매계약의 중개를 의뢰받은" -/
  f9 : w.object = some .realEstate

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "중개보조원으로서 이 사건 매매계약의 중개 업무를 수행함에 있어" -/
  a1 : w.onDuty
  /-- [s9] 원문: "이러한 잘못으로 말미암아 원고들이 입은 재산상 손해" -/
  a2 : w.damage
  /-- [s9] 원문: "이러한 잘못으로 말미암아 원고들이 입은 재산상 손해" -/
  a3 : w.causation

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : BrokerLiable w := by
  have ho := objectOk_of w hf.f9 (by simp [Obj.Covered])
  exact ⟨hf.f1, Or.inl ⟨Or.inr ⟨hf.f2, ha.a1⟩, Or.inl (brokerageAct_of_forming w ho hf.f3 hf.f4),
    Or.inr (Or.inl (Or.inl ⟨by simp [DutyItem, hf.f7], hf.f6, Or.inr hf.f8⟩)), hf.f5, ha.a2, ha.a3⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    actor := some .employee
    dealRole := some .intermediary
    stage := some .forming
    victim := some .party
    clientSide := some .acquirer
    item := some .rights
    object := some .realEstate
    onDuty := True
    damage := True
    causation := True
    investigated := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006다29945-3 — 보정용

법원의 결론: 손해배상책임(공제금 지급책임)이 있다
[s10] 원문: "피고 3은 이러한 잘못으로 말미암아 원고들이 입은 손해를 배상할 책임이 있다"

**미증명** (rule_gap): 중개업자가 아닌 사람이 중개를 의뢰받은 경우 민법 제681조의 선관주의의무로 책임을 진다는 법리가 규칙에 없다. 규칙은 제30조의 책임을 중개업자에 한정할 뿐이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "중개업자가 아닌 거래중개자" -/
  f1 : w.defendant = some .nonBroker
  /-- [s10] 원문: "원고들로부터 그 매매의 중개를 의뢰받고" -/
  f2 : w.requested = some true
  /-- [s10] 원문: "원고들로부터 중개수수료 400만 원을 지급받기도 한 사정" -/
  f3 : w.feePaid = some true
  /-- [s10] 원문: "소외인이 이 사건 각 부동산의 진정한 소유자인지 여부를 확인하지 아니한 채" -/
  f4 : w.item = some .rights
  /-- [s10] 원문: "진정한 소유자인지 여부를 확인하지 아니한 채" -/
  f5 : w.investigated = some false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .nonBroker
    requested := some true
    feePaid := some true
    item := some .rights
    investigated := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.Civil.Brokerage.Cases.C2006Da29945
