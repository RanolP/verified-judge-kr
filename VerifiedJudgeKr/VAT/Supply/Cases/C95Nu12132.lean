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
  /-- [s10] 원문: "소외 금고에게 위 건물을 명도하였으며" -/
  f5 : w.actor = some .supplier
  /-- [s10] 원문: "1991. 6. 26. 위 대지 및 건물을" -/
  f6 : w.date = 19910626
  /-- [s10] 원문: "폐업일을 1992. 5. 29.로 하여" -/
  f7 : w.closedOn = some 19920529

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ OpenAtSupply w := by
  refine ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩, ⟨_, hf.f7, by rw [hf.f6]; decide⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    date := 19910626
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

**미증명** (rule_gap): 중간지급조건부로 폐업 전후에 걸친 공급은 잔존재화가 아니라는 것이 법리(s9)인데, ClosureSupply에는 폐업 전에 계약해 공급 중인 재화를 빼는 규칙이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 건물" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "1991. 6. 26. 위 대지 및 건물을" -/
  f2 : w.contractedOn = some 19910626
  /-- [s10] 원문: "폐업일을 1992. 5. 29.로 하여" -/
  f3 : w.closedOn = some 19920529

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CausedBeforeClosure w := by
  exact ⟨_, _, hf.f2, hf.f3, by decide⟩

#assert_no_extra_axioms partial_holding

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
