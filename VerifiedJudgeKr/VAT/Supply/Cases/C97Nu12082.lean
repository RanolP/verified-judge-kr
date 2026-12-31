import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1999-05-14 선고 97누12082 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1999-05-14_97누12082.md` (sha256 `36171ac5a87b2ae3…`).
문장 대장: `docs/vat6/ledger/97누12082.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C97Nu12082

namespace I1

/-!
## 쟁점 97누12082-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s11] 원문: "원심의 이러한 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 다툼은 동업 해체에 따른 분할 이전이 사업의 양도인지다. 업종은 같지만 공동사업체가 구분된 사업단위 없이 해체된 것이라 동일성이 없다는 판단을 끌어내는 조문·일반 법리가 규칙에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 지상에 건물을 신축하여 분양하는 사업" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "사업종목을 부동산매매로 하는" -/
  f2 : w.business = some .realEstateDealing
  /-- [s10] 원문: "각자 종전과 동일한 종목의 단독사업을 영위" -/
  f3 : w.transfereeSameBusiness = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing
    transfereeSameBusiness := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 97누12082-2 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s13] 원문: "이는 재화의 공급에 해당한다고 판단하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "그 지상에 건물을 신축하여 분양하는 사업" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "사업종목을 부동산매매로 하는" -/
  f2 : w.business = some .realEstateDealing
  /-- [s10] 원문: "그 지상에 건물을 신축하여 분양하는 사업을 동업하기로 약정한 뒤" -/
  f3 : w.usedInBusiness = some true
  /-- [s10] 원문: "3등분하여 각자에게 공유물분할을 원인으로 한 각 소유권이전등기를 경료하고" -/
  f4 : w.cause = some .partitionToPartners
  /-- [s10] 원문: "원고 등 3인은 1994. 12. 28. 이 사건 건물 전체에 관하여 원고 등 3인 공유의 소유권보존등기를 경료한 후 1994. 12. 31. 그 중 미분양 부분을" -/
  f5 : w.actor = some .supplier
  /-- [s10] 원문: "사업종목을 부동산매매로 하는 공동 명의의 사업자등록을 마치고 분양사업을 시작한 사실" -/
  f6 : w.jointBusinessAsset = some true

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f1], Or.inl ⟨⟨_, hf.f2⟩, hf.f3⟩, hf.f5, _, hf.f4, Or.inl hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing
    usedInBusiness := some true
    cause := some .partitionToPartners
    actor := some .supplier
    jointBusinessAsset := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.VAT.Supply.Cases.C97Nu12082
