import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1992-07-28 선고 91누6221 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-07-28_91누6221.md` (sha256 `5ea812e30e7be620…`).
문장 대장: `docs/vat6/ledger/91누6221.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C91Nu6221

namespace I1

/-!
## 쟁점 91누6221-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s16] 원문: "부가가치세의 부과대상이 되는 재화의 공급임이 명백하다"

이 판결이 스스로 세운 법리로 증명함: business_asset_disposal
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "부동산임대업을 경영하여 오다가" -/
  f1 : w.business = some .rental
  /-- [s13] 원문: "그의 소유인 이 사건 건물만으로 부동산임대업을 경영하여 오다가" -/
  f2 : w.usedInBusiness = some true
  /-- [s13] 원문: "이 사건 건물만으로" -/
  f3 : w.object = some .building
  /-- [s13] 원문: "위 건물을 대금 685,000,000원에 매도하기로 하는 계약" -/
  f4 : w.cause = some .sale
  /-- [s13] 원문: "소유권이전등기를 경료하여 준 사실" -/
  f5 : w.actor = some .supplier

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .sale
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 91누6221-2 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s15] 원문: "잔존하는 재화의 자기에 대한 공급으로 의제할 수 없다고 판단한 것은"

**미증명** (no_facts): `ClosureSupply`는 폐업 전에 계약한 재화를 빼지만 계약일(1989. 4. 6., s14)과 비교할 폐업일이 없다. 판결은 "그 때에 비로소 사업을 폐지하였을 뿐 그전에 폐지한 바 없다면"이라는 가정으로만 말한다(s14). 빠진 사실: 폐업일.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "이 사건 건물만으로" -/
  f1 : w.object = some .building
  /-- [s13] 원문: "부동산임대업을 경영하여 오다가" -/
  f2 : w.business = some .rental
  /-- [s14] 원문: "소유권이전등기를 하여 주었음" -/
  f3 : w.cause = some .sale

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .rental
    cause := some .sale }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C91Nu6221
