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

이 판결이 스스로 세운 법리로 증명함: business_identity
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "이 사건 대지와 건물을 소유하고 부동산임대업을 영위" -/
  f1 : w.business = some .rental
  /-- [s8] 원문: "이 사건 건물에 입주한 임차인들의" -/
  f2 : w.usedInBusiness = some true
  /-- [s8] 원문: "이 사건 대지와 건물을 소유" -/
  f3 : w.object = some .building
  /-- [s8] 원문: "두산기업의 협의수용에 응함" -/
  f4 : w.cause = some .expropriation
  /-- [s8] 원문: "위 임대업을 영위하던 중에 양도하였고" -/
  f5 : w.actor = some .supplier
  /-- [s8] 원문: "1981.4.15 을지로 1가 제6지구 재개발사업시행계획에 의거하여 서울시 고시 제42호로 재개발사업시행인가를 받은 두산기업의 협의수용에 응함에 있어 그 보상금액을 위 대지와 이 사건 건물부분으로 각 구별하여 기재하지 아니하고 그 총액을 금 2,450,000,000원으로 정하여 당일 계약금 및 중도금조로 1,150,000,000원을 지급받으면서" -/
  f6 : w.date = 19810415
  /-- [s8] 원문: "이를 매입하여 원고 등이 영위하고 있던 부동산임대업을 계속하려 한 것이 아니었으므로 두산기업은 이 사건 부동산만을 매수하였을 뿐 원고등의 부동산임대업을 양수하여 그 권리의무를 승계하지 아니한 사실" -/
  f7 : w.transfereeSameBusiness = some false
  /-- [s8] 원문: "1981.4.15 을지로 1가 제6지구 재개발사업시행계획에 의거하여 서울시 고시 제42호로 재개발사업시행인가를 받은 두산기업의 협의수용에 응함에 있어 그 보상금액을 위 대지와 이 사건 건물부분으로 각 구별하여 기재하지 아니하고 그 총액을 금 2,450,000,000원으로 정하여" -/
  f8 : w.contractedOn = some 19810415
  /-- [s8] 원문: "폐업은 1981.4.30에 한것으로 신고한 사실" -/
  f9 : w.closedOn = some 19810430

theorem holding (w : World) (hf : Findings w) : Supplied w ∧ NotBusinessTransfer w ∧ CausedBeforeClosure w := by
  refine ⟨⟨by simp [Goods, hf.f3], Or.inl ⟨⟨_, hf.f1⟩, hf.f2⟩, hf.f5, _, hf.f4, Or.inl (by rw [hf.f6]; decide)⟩,
    Or.inr (Or.inr (Or.inl ⟨by simp [hf.f6], hf.f7⟩)), _, _, hf.f8, hf.f9, by decide⟩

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
    transfereeSameBusiness := some false
    contractedOn := some 19810415
    closedOn := some 19810430 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Supply.Cases.C85Nu517
