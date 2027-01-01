import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1995-10-13 선고 95누8225 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-10-13_95누8225.md` (sha256 `c2c46f944d66d46d…`).
문장 대장: `docs/vat6/ledger/95누8225.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C95Nu8225

namespace I1

/-!
## 쟁점 95누8225-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "부가가치세의 과세대상이 된다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: business_asset_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "나머지 부분은 1986년부터 임대하여 임대업을 영위하여 오던" -/
  f1 : w.business = some .rental
  /-- [s10] 원문: "나머지 부분은 1986년부터 임대하여 임대업을 영위" -/
  f2 : w.usedInBusiness = some true
  /-- [s10] 원문: "이 사건 건물(지하 1층, 지상 4층)을 신축" -/
  f3 : w.object = some .building
  /-- [s10] 원문: "금 3,800,000,000원에 매도하는 내용의 매매계약" -/
  f4 : w.cause = some .sale
  /-- [s10] 원문: "그 소유권이전등기를 경료하여 준 뒤" -/
  f5 : w.actor = some .supplier
  /-- [s10] 원문: "1991.10.14. 위 대지 및 그 지상의 이 사건 건물을" -/
  f6 : w.contractedOn = some 19911014
  /-- [s10] 원문: "임대업을 영위하여 오던 중 1991.10.14. 위 대지 및 그 지상의 이 사건 건물을 소외 영중농업협동조합에" -/
  f7 : ∀ d : Nat, w.closedOn = some d → 19911014 ≤ d
  /-- [s10] 원문: "같은 해 12.23. 임대업의 폐업신고를 하였으며" -/
  f8 : ∃ d : Nat, w.closedOn = some d ∧ d ≤ 19911223

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ CausedBeforeClosure w := by
  obtain ⟨d, hd, _⟩ := hf.f8
  exact ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩, _, d, hf.f6, hd, hf.f7 d hd⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier
    contractedOn := some 19911014
    closedOn := some 19911223 }

theorem consistent : Findings model := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, fun d h => by cases h; decide, ⟨19911223, rfl, by decide⟩⟩

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C95Nu8225
