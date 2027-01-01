import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1992-10-13 선고 92누8323 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-10-13_92누8323.md` (sha256 `860464618023c494…`).
문장 대장: `docs/vat6/ledger/92누8323.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C92Nu8323

namespace I1

/-!
## 쟁점 92누8323-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s8] 원문: "부가가치세법상의 과세대상이 되는 것이라 할 것이다"

이 판결이 스스로 세운 법리로 증명함: business_asset_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "부동산임대업의 사업자등록까지 마친 후 임대업을 영위하다가" -/
  f1 : w.business = some .rental
  /-- [s7] 원문: "위 건물을 사업장으로 하는 부동산임대업" -/
  f2 : w.usedInBusiness = some true
  /-- [s7] 원문: "이 사건 건물을 신축하고" -/
  f3 : w.object = some .building
  /-- [s7] 원문: "대금 1,752,160,000원에 매도하면서" -/
  f4 : w.cause = some .sale
  /-- [s7] 원문: "소유권이전등기와 건물명도를 하고" -/
  f5 : w.actor = some .supplier
  /-- [s7] 원문: "1990.2.15. 위 건물과 대지를 소외 금강공업 주식회사에게 대금 1,752,160,000원에 매도하면서" -/
  f6 : w.contractedOn = some 19900215
  /-- [s7] 원문: "사실상 1990.3.5.경의 폐업과 동시에 건물을 양도한 것이어서" -/
  f7 : ∃ d : Nat, w.closedOn = some d ∧ 19900301 ≤ d

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ CausedBeforeClosure w := by
  obtain ⟨d, hd, hb⟩ := hf.f7
  exact ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩, _, d, hf.f6, hd, Nat.le_trans (by decide) hb⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    contractedOn := some 19900215
    closedOn := some 19900305 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨19900305, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C92Nu8323
