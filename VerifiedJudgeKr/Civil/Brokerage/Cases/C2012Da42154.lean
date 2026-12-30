import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2014-07-10 선고 2012다42154 (공제금)

원문: precedent-kr `민사/대법원/대법원_2014-07-10_2012다42154.md` (sha256 `d93e90e80181f8ed…`).
문장 대장: `docs/broker33/ledger/2012다42154.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2012Da42154

namespace I1

/-!
## 쟁점 2012다42154-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s33] 원문: "이 사건 매매계약의 알선 및 그 체결 이후 과정에서의 소외 1의 행위는 공인중개사법 제30조 제1항에서 정한 “중개업자가 중개행위를 함에 있어서 고의 또는 과실로 인하여 거래당사자에게 재산상의 손해를 발생하게 한 때”에 해당한다고 봄이 타당하다"

**미증명** (vocab_gap): 순환: 원심은 계약금 손해가 고의 또는 과실로 인하여 발생한 손해로 보기 어렵다고 해 인과관계까지 부정했고(s34) 대법원이 그 점을 뒤집었다(s32·s33). 규칙은 인과관계의 평가(causation)를 그대로 요구하고 이를 끌어낼 값 필드가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (10개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "손해배상책임을 보장하기 위하여 피고와 공제기간 2010. 1. 6.부터 2011. 1. 5.까지, 공제금액 1억 원으로 정한 공제계약을 체결하였다" -/
  f1 : w.defendant = some .association
  /-- [s22] 원문: "피고와 공제기간 2010. 1. 6.부터 2011. 1. 5.까지, 공제금액 1억 원으로 정한 공제계약을 체결하였다" -/
  f2 : w.poolCovered = some true
  /-- [s24] 원문: "중개업자인 소외 1은 원고가 이 사건 부동산을 매수할 자금이 부족한 사정을 알고 있었음에도" -/
  f3 : w.actor = some .broker
  /-- [s11] 원문: "하남시 (주소 생략) 전 830㎡ 및 그 지상 건물" -/
  f4 : w.object = some .land
  /-- [s14] 원문: "원고는 2010. 3. 10. 소외 1의 중개로 소외 2와 사이에 이 사건 부동산을 12억 5,000만 원에 매수하되" -/
  f5 : w.dealRole = some .intermediary
  /-- [s12] 원문: "적극적인 권유를 받고, 이 사건 부동산을 매수하기로 하였다" -/
  f6 : w.stage = some .forming
  /-- [s32] 원문: "원고에게 미등기전매의 실현 가능성이 매우 높은 것처럼 그릇된 정보를 제공하면서" -/
  f7 : w.wrongInfo = some true
  /-- [s32] 원문: "이 사건 부동산의 미등기전매 가능성에 관하여 제대로 확인하지 아니하고" -/
  f8 : w.verified = some false
  /-- [s32] 원문: "원고로 하여금 매수자금이 부족한 상태에서 이 사건 매매계약의 체결에 이르게 하였고" -/
  f9 : w.reliedOn = some true
  /-- [s14] 원문: "원고는 2010. 3. 10. 소외 1의 중개로 소외 2와 사이에 이 사건 부동산을 12억 5,000만 원에 매수하되" -/
  f10 : w.victim = some .party

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "이 사건 매매계약의 해제로 계약금을 잃게 되는 손해를 입게 하였다" -/
  a1 : w.damage

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : w.importantMatter → w.causation → PoolLiable w := by
  exact fun m c => ⟨hf.f1, hf.f2, Or.inl ⟨Or.inl hf.f3, Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f4 (by simp [Obj.Covered])) hf.f5 hf.f6),
    Or.inr (Or.inl (Or.inr (Or.inl ⟨m, hf.f7, hf.f8, hf.f9⟩))), hf.f10, ha.a1, c⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .association
    poolCovered := some true
    actor := some .broker
    object := some .land
    dealRole := some .intermediary
    stage := some .forming
    wrongInfo := some true
    verified := some false
    reliedOn := some true
    victim := some .party
    damage := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012다42154-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s30] 원문: "이 사건 매매계약에 대한 소외 1의 관여는 이 사건 매매계약이 체결됨으로써 종료하는 것이 아니라 이 사건 부동산의 미등기전매 내지 이를 통한 원고의 중도금 및 잔금 지급 등의 계약상 의무가 원만하게 이행될 수 있도록 계속되는 것으로 예정되어 있었다고 보아야 한다"

**미증명** (vocab_gap): 순환: 계약 체결 뒤의 관여도 중개행위인지가 쟁점인데, 규칙은 이행의 주선이 예정되어 있었다는 평가(followThroughPlanned)를 요구하고 그 평가가 곧 다투어진 결론이다. 그 평가를 끌어낼 사실(양도소득세의 보관, 전득자 물색, 잔금 연기 요청)을 옮길 값 필드가 없다
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "하남시 (주소 생략) 전 830㎡ 및 그 지상 건물" -/
  f1 : w.object = some .land
  /-- [s14] 원문: "원고는 2010. 3. 10. 소외 1의 중개로 소외 2와 사이에 이 사건 부동산을 12억 5,000만 원에 매수하되" -/
  f2 : w.dealRole = some .intermediary
  /-- [s28] 원문: "이 사건 매매계약 체결 후에도 스스로 이 사건 부동산의 전득자나 공동매수인을 구하려고 노력하였을 뿐 아니라" -/
  f3 : w.stage = some .performance

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.followThroughPlanned → BrokerageAct w := by
  exact fun h => ⟨objectOk_of w hf.f1 (by simp [Obj.Covered]), hf.f2, Or.inr (Or.inl ⟨hf.f3, h⟩)⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .land
    dealRole := some .intermediary
    stage := some .performance }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2012Da42154
