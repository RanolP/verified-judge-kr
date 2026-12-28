import VerifiedJudgeKr.Civil.Brokerage.Rules

/-!
# 대법원 2013-01-24 선고 2010다16519 (약정금등)

원문: precedent-kr `민사/대법원/대법원_2013-01-24_2010다16519.md` (sha256 `9ae93d286ecec10e…`).
문장 대장: `docs/broker33/ledger/2010다16519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Brokerage.Cases.C2010Da16519

namespace I1

/-!
## 쟁점 2010다16519-1 — 보정용

법원의 결론: 중개행위에 해당한다(책임의 다른 요건은 따로 본다)
[s19] 원문: "공인중개사법이 정한 중개대상물의 중개행위라고 판단한 원심판결은 결론에 있어서 정당하고"

이 판결이 스스로 세운 법리로 증명함: future_building
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이미 건축이 완료되어 있던 상태에 있었고, 이 사건 아파트는 주택조합이 시행하는 주택재개발사업에 의하여 건축되는 것으로서 건축 이전부터 조합원들에 대한 분양 세대수가 객관적으로 지정·확보되어 있어서 향후 추첨을 통하여 특정 조합원들에 대한 분양 목적물이 확정되게 되는 것일 뿐이며, 이 사건 분양계약은 이 사건 아파트의 조합원 분양 세대 중 당초 조합원과의 조합가입계약이 해지됨에 따라 시행대행사인 가인주택건설 주식회사가 이미 확보하고 있다는 32평형 1세대를 대상으로 하는 것" -/
  f1 : w.object = some .assuredUnit
  /-- [s19] 원문: "이 사건 분양계약을 중개한 1심공동피고의 행위" -/
  f2 : w.dealRole = some .intermediary
  /-- [s19] 원문: "이 사건 분양계약을 중개한" -/
  f3 : w.stage = some .forming

theorem holding (w : World) (hf : Findings w) : BrokerageAct w := by
  exact brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .assuredUnit
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다16519-2 — 보정용

법원의 결론: 제30조에 따른 손해배상책임(공제금 지급책임) 또는 중개보조원 자신의 불법행위책임이 있다
[s21] 원문: "이 사건 공제계약에 기한 공제금청구를 일부 인용한 제1심판결을 그대로 유지한 것은 정당한 것으로 수긍할 수 있고"

**미증명** (no_facts): 순환: 과실 있는 중개행위로 손해를 입었다는 점이 상고이유 제2점·제3점에서 다투어진 점인데, 판결문에는 어떤 행위가 과실인지 말하는 사실이 없고 결론만 있다. 공제기간 안의 사고라는 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "이미 건축이 완료되어 있던 상태에 있었고, 이 사건 아파트는 주택조합이 시행하는 주택재개발사업에 의하여 건축되는 것으로서 건축 이전부터 조합원들에 대한 분양 세대수가 객관적으로 지정·확보되어 있어서 향후 추첨을 통하여 특정 조합원들에 대한 분양 목적물이 확정되게 되는 것일 뿐이며, 이 사건 분양계약은 이 사건 아파트의 조합원 분양 세대 중 당초 조합원과의 조합가입계약이 해지됨에 따라 시행대행사인 가인주택건설 주식회사가 이미 확보하고 있다는 32평형 1세대를 대상으로 하는 것" -/
  f1 : w.object = some .assuredUnit
  /-- [s19] 원문: "이 사건 분양계약을 중개한 1심공동피고의 행위" -/
  f2 : w.dealRole = some .intermediary
  /-- [s19] 원문: "이 사건 분양계약을 중개한" -/
  f3 : w.stage = some .forming

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : LiabilityAct w ∧ ObjectOk w ∧ w.dealRole = some .intermediary := by
  exact ⟨Or.inl (brokerageAct_of_forming w (objectOk_of w hf.f1 (by simp [Obj.Covered])) hf.f2 hf.f3), objectOk_of w hf.f1 (by simp [Obj.Covered]), hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .assuredUnit
    dealRole := some .intermediary
    stage := some .forming }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Brokerage.Cases.C2010Da16519
