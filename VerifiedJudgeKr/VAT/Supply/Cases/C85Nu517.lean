import VerifiedJudgeKr.VAT.Supply.Rules

/-!
# 대법원 1985-11-26 선고 85누517 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1985-11-26_85누517.md` (sha256 `48f03c93a3dae25e…`).
문장 대장: `docs/vat6/ledger/85누517.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Supply.Cases.C85Nu517

namespace I1

/-!
## 쟁점 85누517-1 — hold-out(사후 검증)

법원의 결론: 과세되는 재화의 공급이다
[s10] 원문: "재화의 공급에 해당하여 부가가치세의 과세대상이 된다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지와 건물을 소유하고 부동산임대업을 영위" -/
  f1 : w.business = some .rental
  /-- [s8] 원문: "이 사건 건물에 입주한 임차인들의" -/
  f2 : w.usedInBusiness = some true
  /-- [s8] 원문: "이 사건 대지와 건물을 소유" -/
  f3 : w.object = some .building
  /-- [s8] 원문: "두산기업의 협의수용에 응함" -/
  f4 : w.cause = some .expropriation
  /-- [s8] 원문: "원고등은 원판시 이 사건 대지와 건물을 소유" -/
  f5 : w.actor = some .supplier
  /-- [s8] 원문: "당일 계약금 및 중도금조로 1,150,000,000원을 지급받으면서" -/
  f6 : w.date = 19810415
  /-- [s8] 원문: "원고 등이 영위하고 있던 부동산임대업을 계속하려 한 것이 아니었으므로" -/
  f7 : w.transfereeSameBusiness = some false

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ NotBusinessTransfer w := by
  refine ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, Or.inl (by rw [hf.f6]; decide)⟩, Or.inr (Or.inr (Or.inl ⟨by simp [hf.f6], hf.f7⟩))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    business := some .rental
    usedInBusiness := some true
    object := some .building
    cause := some .expropriation
    actor := some .supplier
    date := 19810415
    transfereeSameBusiness := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C85Nu517
