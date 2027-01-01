import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2012-05-09 선고 2012두720 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-05-09_2012두720.md` (sha256 `f1df9b7eba015ebd…`).
문장 대장: `docs/inh13/ledger/2012두720.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2012Du720

namespace I1

/-!
## 쟁점 2012두720-1 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s10] 원문: "상속세 과세가액을 결정하기 위해 망인의 상속재산에 가산할 증여재산은 위 토지매입자금 자체이고, 그 가액은 증여 당시의 가액인 469,200,000원 전부라고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: gift_full_value, heir_at_death
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2007. 12. 31. 법률 제8828호로 개정되기 전의 것) 제13조 제1항 제2호" -/
  f1 : w.lawBefore = some 8828
  /-- [s9] 원문: "소외 1이 2007. 8. 13. 사망하여 원고들이 상속한 사실" -/
  f2 : w.death = some 20070813
  /-- [s9] 원문: "소외 1이 2005. 10. 31. 당시 배우자인 소외 2에게 토지매입자금 469,200,000원을 증여한 사실" -/
  f3 : w.giftMade = true
  /-- [s9] 원문: "소외 1이 2005. 10. 31. 당시 배우자인 소외 2에게 토지매입자금 469,200,000원을 증여한 사실" -/
  f4 : w.giftTiming = .on 20051031
  /-- [s9] 원문: "당시 배우자인 소외 2에게 토지매입자금 469,200,000원을 증여한 사실, 소외 2가 위 증여액에서 배우자증여공제액 3억 원을 뺀 169,200,000원을 증여세 과세표준으로 하여 계산한 증여세 23,840,000원을 납부한 사실, 소외 1과 소외 2는 2006. 11. 16. 협의이혼한 사실" -/
  f5 : w.donee = some .formerSpouse
  /-- [s9] 원문: "토지매입자금 469,200,000원을 증여한 사실" -/
  f6 : w.giftValue = some 469200000

theorem holding (w : World) (hf : Findings w) : GiftAdded w ∧ AddedValue w 469200000 := by
  have g : GiftAdded w := by
    refine ⟨hf.f3, .formerSpouse, hf.f5, Or.inr (Or.inr ⟨?_, ?_⟩)⟩
    · simp [Gift105, verIn, hf.f1]
    · simp [InYears, Within, Donee.isHeir, oldYears, newYears, hf.f4, hf.f2]
  exact ⟨g, g, hf.f6⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 8828
    death := some 20070813
    giftMade := true
    giftTiming := .on 20051031
    donee := some .formerSpouse
    giftValue := some 469200000 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2012Du720
