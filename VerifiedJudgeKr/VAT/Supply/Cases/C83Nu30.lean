import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1984-01-24 선고 83누30 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1984-01-24_83누30.md` (sha256 `ff90c5c4e034ae97…`).
문장 대장: `docs/vat6/ledger/83누30.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C83Nu30

namespace I1

/-!
## 쟁점 83누30-1 — hold-out(사후 검증)

법원의 결론: 재화의 공급이 아니다
[s18] 원문: "자가 공급에 해당한다고는 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: sale_kept_open_lease
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 아파트 60세대분을 건축하여" -/
  f1 : w.object = some .building
  /-- [s10] 원문: "주택건설 및 부동산매매를 업으로 하여 설립된 회사" -/
  f2 : w.business = some .realEstateDealing
  /-- [s10] 원문: "미분양 42세대중 일부인 15세대분을 그 분양이 될 때까지 일시적으로 타에 임대하면서" -/
  f3 : w.use = some .exemptBusiness
  /-- [s10] 원문: "분양의 목적으로 이 사건 아파트 60세대분을 건축하여" -/
  f4 : w.builtForSale = some true
  /-- [s10] 원문: "적당한 원매자가 나타나면 그 원매자에게 이를 분양하곤 하였다는 사실" -/
  f5 : w.saleContinuedInLease = some true

theorem holding (w : World) (hf : Findings w) : ¬ SelfSupply w := by
  simp [SelfSupply, NoConversion, IsBuilding, hf.f1, hf.f3, hf.f4, hf.f5]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .building
    business := some .realEstateDealing
    use := some .exemptBusiness
    builtForSale := some true
    saleContinuedInLease := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C83Nu30
