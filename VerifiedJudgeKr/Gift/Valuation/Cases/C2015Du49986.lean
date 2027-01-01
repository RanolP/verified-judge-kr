import VerifiedJudgeKr.Gift.Valuation.Rules

/-!
# 대법원 2016-09-23 선고 2015두49986 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-09-23_2015두49986.md` (sha256 `6828f064a95ca510…`).
문장 대장: `docs/inh60/ledger/2015두49986.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.Valuation.Cases.C2015Du49986

namespace I1

/-!
## 쟁점 2015두49986-1 — 검증용(사후 검증)

법원의 결론: 과세관청의 평가방법이 위법하다
[s26] 원문: "이 사건 처분이 전부 적법하다고 판단한 것에는 이 사건 즉시연금보험의 가액 평가에 관한 법리를 오해한 잘못이 있다"

이 판결이 스스로 세운 법리로 증명함: policy_highest_right
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (9개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세 및 증여세법(2013. 1. 1. 법률 제11609호로 개정되기 전의 것) 제7조 제1항(현행 삭제), 제60조 제1항, 제2항, 제3항" -/
  f1 : w.act = some .ietga
  /-- [s14] 원문: "소외 1의 재산을 상속하였다" -/
  f2 : w.cause = .inheritance
  /-- [s14] 원문: "소외 1이 2012. 6. 18. 사망하자" -/
  f3 : w.baseDate = 20120618
  /-- [s14] 원문: "이 사건 즉시연금보험의 계약상 권리" -/
  f4 : w.asset = .other
  /-- [s14] 원문: "이 사건 즉시연금보험의 계약상 권리를 포함한 소외 1의 재산을 상속하였다" -/
  f5 : w.insurancePolicy = true
  /-- [s17] 원문: "이 사건 즉시연금보험의 가액을 납입보험료인 2,040,000,000원으로 평가하고" -/
  f6 : w.policyUsed = some .premium
  /-- [s13] 원문: "소외 1은 2012. 5. 30. 및 2012. 6. 5. 계약자 및 수익자를 소외 1로, 피보험자를 원고 1로, 일시납 보험료를 540,000,000원 및 500,000,000원으로 정한 즉시연금보험계약 2건을 체결하였고" -/
  f7 : w.policyAppliedOn = some 20120530
  /-- [s21] 원문: "청약한 날부터 15일 이내에 청약을 철회하고 납입한 보험료 전액을 환급받거나" -/
  f8 : w.withdrawDays = some 15
  /-- [s24] 원문: "그와 양립할 수 없는 이 사건 즉시연금보험의 보험료 환급권의 가액보다 적은 이상" -/
  f9 : w.annuityLower = some true

theorem holding (w : World) (hf : Findings w) : w.special ≠ some true → PolicyValuedWrong w := by
  intro hs
  refine ⟨.premium, .surrender, hf.f6, ⟨hf.f5, hs, Or.inl ⟨hf.f9, Or.inr ⟨rfl, Or.inr ⟨_, _, hf.f7, hf.f8, ?_⟩⟩⟩⟩, by decide⟩
  rw [hf.f3]
  decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some .ietga
    cause := .inheritance
    baseDate := 20120618
    asset := .other
    insurancePolicy := true
    policyUsed := some .premium
    policyAppliedOn := some 20120530
    withdrawDays := some 15
    annuityLower := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.Valuation.Cases.C2015Du49986
