import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2015-04-23 선고 2013다211193 (부당이득금)

원문: precedent-kr `민사/대법원/대법원_2015-04-23_2013다211193.md` (sha256 `bfe9630743de5936…`).
문장 대장: `docs/rent21/ledger/2013다211193.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2013Da211193

namespace I1

/-!
## 쟁점 2013다211193-1 — 검증용(사후 검증)

법원의 결론: 분양전환가격의 택지비로 볼 금액은 그 기준에 따른 금액이다
[s18] 원문: "이 사건 아파트 부지의 조성원가가 그대로 적용되어야 한다고 본 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: housing_act_no_price, land_self_no_price
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "공공건설임대주택인 이 사건 아파트를 건설하여" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "전용면적 85㎡ 이하 임대의무기간 5년의 공공건설임대주택인 이 사건 아파트" -/
  f2 : w.over85 = some false
  /-- [s17] 원문: "임차인에게 우선하여 분양전환하였으므로" -/
  f3 : w.priorityBuyer = some true
  /-- [s16] 원문: "임차인들에게 임대의무기간을 5년으로 정하여 이 사건 아파트를 임대한 사실" -/
  f4 : w.dutyYears = some 5
  /-- [s17] 원문: "피고가 임대사업자로서 구 주택건설촉진법에 따라 직접 택지를 조성하고" -/
  f5 : w.land = some (.selfDeveloped .housingConstruction)

theorem holding (w : World) (hf : Findings w) : LandCostIs w .actualDevCost := by
  exact ⟨hf.f1, Or.inr ⟨.housingConstruction, hf.f5, Or.inr ⟨by simp [LandAct.HasSupplyPrice], rfl⟩⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    over85 := some false
    priorityBuyer := some true
    dutyYears := some 5
    land := some (.selfDeveloped .housingConstruction) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013다211193-2 — 검증용(사후 검증)

법원의 결론: 상한가격(표준건축비 상한)의 산정이 기준에 맞는다
[s33] 원문: "원심이 이와 같이 산정한 금액이 이 사건 아파트에 대한 정당한 기본 상한가격과 지하층 가산금액을 합산한 금액과 동일하므로"

이 판결이 스스로 세운 법리로 증명함: cap_area
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "공공건설임대주택인 이 사건 아파트를 건설하여" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "전용면적 85㎡ 이하 임대의무기간 5년의 공공건설임대주택인 이 사건 아파트" -/
  f2 : w.over85 = some false
  /-- [s17] 원문: "임차인에게 우선하여 분양전환하였으므로" -/
  f3 : w.priorityBuyer = some true
  /-- [s16] 원문: "임차인들에게 임대의무기간을 5년으로 정하여 이 사건 아파트를 임대한 사실" -/
  f4 : w.dutyYears = some 5
  /-- [s29] 원문: "이 사건 아파트 전체 지상층 면적 33,524.7988㎡" -/
  f5 : w.groundArea = some 335247988
  /-- [s29] 원문: "이 사건 아파트 전체 지하층 면적 501.78㎡" -/
  f6 : w.basementArea = some 5017800
  /-- [s32] 원문: "원심은 이 사건 아파트 전체 계약면적 34,026.5788㎡에 대하여 이 사건 1㎡당 건축비 상한가격 630,300원을 적용하여 기본 상한가격을 산정한 후" -/
  f7 : w.capAreaUsed = some 340265788

theorem holding (w : World) (hf : Findings w) : CapAreaOk w := by
  exact ⟨335247988, 5017800, 340265788, hf.f5, hf.f6, hf.f7, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    over85 := some false
    priorityBuyer := some true
    dutyYears := some 5
    groundArea := some 335247988
    basementArea := some 5017800
    capAreaUsed := some 340265788 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2013다211193-3 — 검증용(사후 검증)

법원의 결론: 그 항목은 실제 건축비에 든다
[s37] 원문: "원심의 이러한 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "공공건설임대주택인 이 사건 아파트를 건설하여" -/
  f1 : w.publicBuilt = some true
  /-- [s17] 원문: "전용면적 85㎡ 이하 임대의무기간 5년의 공공건설임대주택인 이 사건 아파트" -/
  f2 : w.over85 = some false
  /-- [s17] 원문: "임차인에게 우선하여 분양전환하였으므로" -/
  f3 : w.priorityBuyer = some true
  /-- [s16] 원문: "임차인들에게 임대의무기간을 5년으로 정하여 이 사건 아파트를 임대한 사실" -/
  f4 : w.dutyYears = some 5
  /-- [s36] 원문: "건설자금이자, 건설간접비, 현장경비, 일반관리비 등 간접비용" -/
  f5 : w.costItems = [.indirect]

theorem holding (w : World) (hf : Findings w) : CostItemsIn w := by
  refine ⟨by simp [hf.f5], ?_⟩
  intro i hi
  simp [hf.f5] at hi
  subst hi
  trivial

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    publicBuilt := some true
    over85 := some false
    priorityBuyer := some true
    dutyYears := some 5
    costItems := [.indirect] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2013다211193-4 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았거나 규칙이 다루지 않는 결론이다
[s40] 원문: "상고이유서에서도 이 부분에 관한 불복이유의 기재를 찾아볼 수 없다"

**미증명** (court_undetermined): 원심은 산정기준이 적용되지 않는다고 했으나 대법원은 상고이유 기재가 없다는 이유로 상고를 기각해 이 점을 판단하지 않았다. 원심의 결론(`¬ PriceRegulated`)을 증명하려 해도 남은 세대가 임차인의 불응으로 팔린 경우(옛 제21조 제7항, `ThirdPriceRule`)가 아니라는 사실이 판결문에 없다. 우선 분양전환 매수인의 상한(`CapApplies`)이 없다는 부분만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s39] 원문: "임차인들에 대한 우선 분양전환 후 남은 세대를 분양받은 일반분양자들로서" -/
  f1 : w.priorityBuyer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ CapApplies w := by
  intro h
  have := h.2.2.1
  simp [hf.f1] at this

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorityBuyer := some false }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.Civil.RentalConversion.Cases.C2013Da211193
