import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1996-01-23 선고 95누12132 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-01-23_95누12132.md` (sha256 `4c61ca0b10ac4094…`).
문장 대장: `docs/vat6/ledger/95누12132.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C95Nu12132

namespace I1

/-!
## 쟁점 95누12132-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "계약상의 원인에 의하여 재화를 공급한 경우에 해당하는 것이어서 부가가치세의 과세대상이 되는 것"

이 판결이 스스로 세운 법리로 증명함: business_asset_disposal, cause_before_closure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "여관업 및 부동산 임대업에 종사하여" -/
  f1 : w.business = some .rental
  /-- [s10] 원문: "덕진구청 청사용으로 임대" -/
  f2 : w.usedInBusiness = some true
  /-- [s10] 원문: "이 사건 건물" -/
  f3 : w.object = some .building
  /-- [s10] 원문: "금 2,500,000,000원에 매도하기로" -/
  f4 : w.cause = some .sale
  /-- [s10] 원문: "1992. 6. 17. 소외 금고 명의로 위 토지 및 건물에 관하여 소유권이전등기를 마치고" -/
  f5 : w.actor = some .supplier
  /-- [s10] 원문: "1991. 6. 26. 위 대지 및 건물을 소외 전주상호신용금고(이하 소외 금고라고 한다)에 금 2,500,000,000원에 매도하기로 매매계약을 체결" -/
  f6 : w.contractedOn = some 19910626
  /-- [s10] 원문: "폐업일을 1992. 5. 29.로 하여" -/
  f7 : w.closedOn = some 19920529

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ CausedBeforeClosure w := by
  exact ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩, _, _, hf.f6, hf.f7, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    contractedOn := some 19910626
    closedOn := some 19920529 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누12132-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s11] 원문: "적용될 여지도 없다"

이 판결이 스스로 세운 법리로 증명함: cause_before_closure
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 건물" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "1991. 6. 26. 위 대지 및 건물을" -/
  f2 : w.contractedOn = some 19910626
  /-- [s10] 원문: "폐업일을 1992. 5. 29.로 하여" -/
  f3 : w.closedOn = some 19920529

theorem holding (w : World) (hf : Findings w) : ¬ ClosureSupply w := by
  intro h
  exact h.2.2.2.2.2 ⟨_, _, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    contractedOn := some 19910626
    closedOn := some 19920529 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C95Nu12132
