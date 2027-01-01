import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-07-24 선고 2006두2459 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-07-24_2006두2459.md` (sha256 `5f07e2f95c3e0d71…`).
문장 대장: `docs/vat6/ledger/2006두2459.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du2459

namespace I1

/-!
## 쟁점 2006두2459-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s9] 원문: "부가가치세의 과세대상이 되는 재화의 공급이라 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: business_asset_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "부동산임대업을 영위하다가" -/
  f1 : w.business = some .rental
  /-- [s9] 원문: "자신의 임대사업에 제공되던 이 사건 건물" -/
  f2 : w.usedInBusiness = some true
  /-- [s9] 원문: "이 사건 건물" -/
  f3 : w.object = some .building
  /-- [s9] 원문: "위 건물과 대지를 소외인에게 매도한" -/
  f4 : w.cause = some .sale
  /-- [s9] 원문: "위 건물과 대지를 소외인에게 매도한 후 2000. 11. 30. 폐업한 사실, 소외인은 2000. 12. 6. 위 건물과 대지에 관하여 소유권이전등기를 마치는" -/
  f5 : w.actor = some .supplier
  /-- [s9] 원문: "2000. 10. 30. 위 건물과 대지를 소외인에게 매도한 후" -/
  f6 : w.contractedOn = some 20001030
  /-- [s9] 원문: "2000. 11. 30. 폐업한 사실" -/
  f7 : w.closedOn = some 20001130
  /-- [s9] 원문: "2000. 10. 30. 위 건물과 대지를 소외인에게 매도한 후 2000. 11. 30. 폐업한 사실, 소외인은 2000. 12. 6. 위 건물과 대지에 관하여 소유권이전등기를 마치는" -/
  f8 : 20001030 ≤ w.date ∧ w.date ≤ 20001206
  /-- [s9] 원문: "간이과세자로 사업자등록을 한 사실" -/
  f9 : w.transfereeSimplified = some true

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ NotBusinessTransfer w ∧ CausedBeforeClosure w := by
  exact ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩,
    Or.inl ⟨Nat.le_trans (by decide) hf.f8.1, Nat.lt_of_le_of_lt hf.f8.2 (by decide), hf.f9⟩, _, _, hf.f6, hf.f7, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    contractedOn := some 20001030
    closedOn := some 20001130
    date := 20001030
    transfereeSimplified := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2006Du2459
