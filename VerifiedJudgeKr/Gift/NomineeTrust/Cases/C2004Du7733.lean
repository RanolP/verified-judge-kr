import VerifiedJudgeKr.Gift.NomineeTrust.Rules

/-!
# 대법원 2006-05-12 선고 2004두7733 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2006-05-12_2004두7733.md` (sha256 `d975e9e8947197b2…`).
문장 대장: `docs/gift45/ledger/2004두7733.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.NomineeTrust.Cases.C2004Du7733

namespace I1

/-!
## 쟁점 2004두7733-1 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s20] 원문: "조세회피목적이 있었다고 보아 개정 상속세법 제32조의2 제1항을 적용하여 한 증여세 부과처분이 적법하다고 판단한 원심판결에는 조세회피목적의 해석에 관한 법리를 오해하였거나 채증법칙에 위배하여 사실을 오인함으로써 판결 결과에 영향을 미친 위법이 있다"

이 판결이 스스로 세운 법리로 증명함: avoidance_incidental, avoidance_no_decree
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1993. 12. 31. 법률 제4662호 개정되기 전의 것) 제32조의2 제1항" -/
  f1 : w.lawBefore = some 4662
  /-- [s17] 원문: "원고 이름으로 이 사건 제2 주식(신주)을 인수하게 된 것일 뿐" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "소외 1이 원고에게 이 사건 제2 주식을 명의신탁한 것은 상법상 요구되는 발기인 수의 충족 등을 위한 것으로서" -/
  a1 : w.reason = .other
  /-- [s17] 원문: "명의신탁 전·후로 별다른 차이가 없어 사실상 회피되는 종합소득세액이 거의 없는" -/
  a2 : w.saving = .minor

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  exact excepted_of_no_avoidance w (by simp [Has, hf.f1]) (by simp [ha.a1, ha.a2])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4662
    asset := .share
    reason := .other
    saving := .minor }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004두7733-2 — 보정용

법원의 결론: 증여의제가 성립하지 않는다(과세 위법)
[s23] 원문: "위 규정의 적용이 없다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: avoidance_gift_tax_old
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990. 12. 31. 법률 제4283호로 개정되기 전의 것) 제32조의2 제1항" -/
  f1 : w.lawBefore = some 4283
  /-- [s23] 원문: "소외 1이 이 사건 제1 주식을 원고 명의로 인수할 당시" -/
  f2 : w.asset = .share

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s23] 원문: "원고에 대한 증여를 은폐하여 증여세를 회피할 목적이 없었다고 보아" -/
  a1 : ¬ w.giftTaxAvoidance

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excepted w := by
  refine Or.inl (Or.inr ⟨?_, ?_, Or.inl ha.a1⟩)
  · simp [Has, hf.f1]
  · simp [Lacks, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4283
    asset := .share }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Gift.NomineeTrust.Cases.C2004Du7733
