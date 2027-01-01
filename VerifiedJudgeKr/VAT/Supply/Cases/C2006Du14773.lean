import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 2008-06-12 선고 2006두14773 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-06-12_2006두14773.md` (sha256 `7178100003db879a…`).
문장 대장: `docs/vat6/ledger/2006두14773.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C2006Du14773

namespace I1

/-!
## 쟁점 2006두14773-1 — 보정용

법원의 결론: 과세되는 재화의 공급이다
[s14] 원문: "부가가치세 과세대상이라고 판단하였는바, 이는 위 법리에 따른 것으로서 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "원고가 부동산임대업을 영위하던 사업자" -/
  f1 : w.business = some .rental
  /-- [s14] 원문: "자신의 부동산임대업에 제공되던 이 사건 부동산" -/
  f2 : w.usedInBusiness = some true
  /-- [s14] 원문: "이 사건 부동산" -/
  f3 : w.object = some .realEstate
  /-- [s14] 원문: "이 사건 부동산을 양도한 것" -/
  f4 : w.cause = some .transfer
  /-- [s14] 원문: "자신의 부동산임대업에 제공되던 이 사건 부동산을 양도한 것" -/
  f5 : w.actor = some .supplier

theorem holding (w : World) (hf : Findings w) : Supplied w := by
  exact ⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, trivial⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .realEstate
    cause := some .transfer
    actor := some .supplier }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C2006Du14773
