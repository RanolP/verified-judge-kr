import VerifiedJudgeKr.Civil.Mortgage.Rules

/-!
# 대법원 2010-10-28 선고 2010다46756 (부당이득금반환)

원문: precedent-kr `민사/대법원/대법원_2010-10-28_2010다46756.md` (sha256 `e902344335ca667e…`).
문장 대장: `docs/mort360/ledger/2010다46756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Mortgage.Cases.C2010Da46756

namespace I1

/-!
## 쟁점 2010다46756-1 — 보정용

법원의 결론: 배당받은 다른 채권자에게 부당이득을 구할 수 없다
[s11] 원문: "우선변제권을 상실한 원고와의 관계에서 법률상 원인 없는 이득에 해당한다고 볼 수 없다고 판단하였다"

이 판결이 스스로 세운 법리로 증명함: no_restitution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "물상대위권을 행사하기 전에, 피고 산하 서대구세무서장이 국세징수법 제41조에 의하여 토지수용보상금지급청구권을 압류함으로써 소외인을 대위하여 추심권을 취득하고 이러한 추심권자의 자격으로 한국토지공사로부터 토지수용보상금을 지급받은" -/
  f1 : w.beforePayout = some false
  /-- [s11] 원문: "추심권자의 자격으로 한국토지공사로부터 토지수용보상금을 지급받은" -/
  f2 : w.recipient = some .otherCreditor

theorem holding (w : World) (hf : Findings w) : NoRestitution w := by
  exact ⟨Or.inr (Or.inr (Or.inl hf.f1)), hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    beforePayout := some false
    recipient := some .otherCreditor }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다46756-2 — 보정용

법원의 결론: 물상대위로 우선변제를 받지 못한다
[s16] 원문: "‘압류재산에 관계되는 저당권에 의하여 담보된 채권’으로 볼 수는 없다"

이 판결이 스스로 세운 법리로 증명함: tax_distribution
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "저당목적물인 이 사건 부동산이 수용됨으로써 저당목적물의 변형물인 소외인의 토지수용보상금지급청구권" -/
  f1 : w.fund = some .expropriation
  /-- [s11] 원문: "물상대위권을 행사하기 전에, 피고 산하 서대구세무서장이 국세징수법 제41조에 의하여 토지수용보상금지급청구권을 압류함으로써 소외인을 대위하여 추심권을 취득하고 이러한 추심권자의 자격으로 한국토지공사로부터 토지수용보상금을 지급받은" -/
  f2 : w.beforePayout = some false
  /-- [s11] 원문: "서대구세무서장이 국세징수법 제41조에 의하여 토지수용보상금지급청구권을 압류함으로써 소외인을 대위하여 추심권을 취득하고 이러한 추심권자의 자격으로 한국토지공사로부터 토지수용보상금을 지급받은" -/
  f3 : w.taxDistribution = some true

theorem holding (w : World) (hf : Findings w) : TaxDistributionExcluded w := by
  exact ⟨hf.f3, ⟨_, hf.f1, trivial⟩, Or.inr hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    fund := some .expropriation
    beforePayout := some false
    taxDistribution := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.Mortgage.Cases.C2010Da46756
