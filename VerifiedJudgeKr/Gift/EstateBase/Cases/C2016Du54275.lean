import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2018-12-13 선고 2016두54275 (상속세부과처분취소청구의소[상속세산출세액에서 공제하는 증여세액의 범위 사건])

원문: precedent-kr `세무/대법원/대법원_2018-12-13_2016두54275.md` (sha256 `b32f0e52457b0e89…`).
문장 대장: `docs/inh13/ledger/2016두54275.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2016Du54275

namespace I1

/-!
## 쟁점 2016두54275-1 — 검증용(사후 검증)

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s30] 원문: "원심이 피상속인 소외 1의 상속인이 그 상속개시일 10년 이전에 소외 1로부터 증여받은 재산은 모두 상속재산가액에 합산되어야 한다는 이유로 이에 반하는 원고들의 주장을 배척한 것은 정당하다"

이 판결이 스스로 세운 법리로 증명함: heir_at_death, sub_heir
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 3. 23. 법률 제11690호로 개정되기 전의 것) 제1조 제1항(현행 제3조 참조), 제3조 제1항(현행 제2조 제4호, 제3조의2 제1항, 제2항 참조), 제13조 제1항 제1호" -/
  f1 : w.lawBefore = some 11690
  /-- [s12] 원문: "소외 1은 2013. 2. 22. 사망하였으나" -/
  f2 : w.death = some 20130222
  /-- [s9] 원문: "손자들인 원고 2에게 500,000,000원을, 원고 3에게 300,000,000원을 증여한 것" -/
  f3 : w.giftMade = true
  /-- [s9] 원문: "소외 1은 2007. 8. 10. 소외 2와 그 배우자인 원고 1 사이의 자녀들로서 손자들인 원고 2에게 500,000,000원을, 원고 3에게 300,000,000원을 증여한 것" -/
  f4 : w.giftTiming = .on 20070810
  /-- [s12] 원문: "소외 2의 상속인들인 원고 1, 원고 2, 원고 3은 대습상속인으로서 나머지 원고들과 함께 소외 1을 공동상속하였다" -/
  f5 : w.donee = some .subHeir

theorem holding (w : World) (hf : Findings w) : GiftAdded w := by
  refine ⟨hf.f3, .subHeir, hf.f5, Or.inr (Or.inr ⟨?_, ?_⟩)⟩
  · simp [Gift105, verIn, hf.f1]
  · simp [InYears, Within, Donee.isHeir, oldYears, newYears, hf.f4, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 11690
    death := some 20130222
    giftMade := true
    giftTiming := .on 20070810
    donee := some .subHeir }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C2016Du54275
