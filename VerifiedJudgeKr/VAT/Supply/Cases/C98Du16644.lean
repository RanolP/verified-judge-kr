import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2001-02-23 선고 98두16644 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-02-23_98두16644.md` (sha256 `dcf1a951a035d7f3…`).
문장 대장: `docs/vat6/ledger/98두16644.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C98Du16644

namespace I3

/-!
## 쟁점 98두16644-3 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s17] 원문: "주된 사업과 관련하여 재화를 공급한 것으로서 부가가치세 과세대상에 해당한다"

**미증명** (no_facts): 시설물이용권이 재산 가치 있는 물건인지(propertyValue)를 따로 평가한 문장이 없다. '재화를 공급한 것'이라는 결론 문장만 있다. 사업 관련성과 양도는 사실에서 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s17] 원문: "창고시설물이용권" -/
  f1 : w.object = some .facilityRight
  /-- [s17] 원문: "항공화물운송주선업을 영위하던" -/
  f2 : w.business = some .otherTaxable
  /-- [s17] 원문: "이 사업의 운영에 창고시설이 필요하여" -/
  f3 : w.usedInBusiness = some true
  /-- [s17] 원문: "이를 양도하였으므로" -/
  f4 : w.cause = some .transfer
  /-- [s17] 원문: "창고시설물이용권을 보유하다가 이를 양도" -/
  f5 : w.actor = some .supplier

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : AsBusiness w ∧ Transferred w := by
  exact ⟨Or.inl ⟨⟨_, hf.f2⟩, hf.f3⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    object := some .facilityRight
    business := some .otherTaxable
    usedInBusiness := some true
    cause := some .transfer
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.VAT.Supply.Cases.C98Du16644
