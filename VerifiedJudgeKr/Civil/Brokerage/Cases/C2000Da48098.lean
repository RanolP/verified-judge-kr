import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2000-12-22 선고 2000다48098 (손해배상(기))

원문: precedent-kr `민사/대법원/대법원_2000-12-22_2000다48098.md` (sha256 `05f552425114d82b…`).
문장 대장: `docs/broker33/ledger/2000다48098.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2000Da48098

namespace I1

/-!
## 쟁점 2000다48098-1 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s10] 원문: "피고의 사무소에서 중개행위를 하면서 거래당사자인 원고에게 재산상의 손해를 발생하게 한 경우에 해당한다"

**미증명** (no_facts): 순환: 계약 체결 뒤 받은 보증금을 전달하는 행위가 중개행위인지가 다투어진 점이다. 사회통념상 중개행위라는 법원의 판단(sociallyBrokerage)을 전제로 받아야만 증명되고, 이행의 주선이 예정되어 있었다고 따로 말한 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "중개업자인 피고" -/
  f1 : w.defendant = some .broker
  /-- [s9] 원문: "그의 사무소를 자기의 중개업에 전용하지 아니하고 제1심 공동피고 소외 1의 중개행위의 장소로 제공한 사실" -/
  f2 : w.placeProvided = some true
  /-- [s9] 원문: "제1심 공동피고 소외 1" -/
  f3 : w.actor = some .outsider
  /-- [s10] 원문: "이 사건 아파트에 관한 새로운 임대차계약의 중개를 의뢰하였고" -/
  f4 : w.object = some .building
  /-- [s10] 원문: "소외 1의 중개로 원고는" -/
  f5 : w.dealRole = some .intermediary
  /-- [s10] 원문: "새로운 임대차계약을 체결한 후, 위 소외 2로부터 지급받은 30,000,000원을 소외 1에게 교부하면서 이를 소외 회사에 전달하도록 하였음에도" -/
  f6 : w.stage = some .performance
  /-- [s10] 원문: "원고는 1998. 6. 4. 소외 2와 사이에 임대차보증금을 55,000,000원으로 한 새로운 임대차계약을 체결한 후" -/
  f7 : w.victim = some .party
  /-- [s9] 원문: "같은 달 16. 그 중 3,000,000원만을 소외 회사에 지급한 채 나머지 27,000,000원을 횡령한 사실" -/
  f8 : w.actDate = some 19980616

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "재산상의 손해를 발생하게 한" -/
  a1 : w.damage
  /-- [s9] 원문: "소외 1의 중개행위로 그 거래당사자인 원고가 입게된 손해" -/
  a2 : w.causation

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : LiabilityAct w → BrokerLiable w := by
  exact fun h => ⟨hf.f1, Or.inr ⟨hf.f2, hf.f3, h, hf.f7, ha.a1, ha.a2, 19980616, hf.f8, by decide⟩⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defendant := some .broker
    placeProvided := some true
    actor := some .outsider
    object := some .building
    dealRole := some .intermediary
    stage := some .performance
    victim := some .party
    actDate := some 19980616
    damage := True
    causation := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Brokerage.Cases.C2000Da48098
