import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 2004-09-24 선고 2003두9886 (상속세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2004-09-24_2003두9886.md` (sha256 `6883a2144d538c01…`).
문장 대장: `docs/inh13/ledger/2003두9886.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C2003Du9886

namespace I3

/-!
## 쟁점 2003두9886-3 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s13] 원문: "원고들이 제출한 증거만으로는 망인이 위와 같은 채무를 부담하고 있었다는 사실을 인정하기 어렵다는 이유로 위 주장을 배척하였는바, 기록에 비추어 살펴보면, 원심의 위와 같은 판단은 정당하고"

**미증명** (circular): 법원이 판단한 것은 채무를 부담했다는 사실을 인정하기 어렵다는 것뿐이고(s13), 그 문장을 전제(owed = false)로 받으면 공제할 수 없다는 목표가 그대로 나온다. 85누928-1과 같은 까닭이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "망인이 위와 같은 채무를 부담하고 있었다는 사실" -/
  f1 : w.item = .debt

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "망인이 위와 같은 채무를 부담하고 있었다는 사실을 인정하기 어렵다" -/
  a1 : w.owed = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2003두9886-4 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s16] 원문: "위 원고들에게 위와 같은 특별한 사정이 있다는 사실을 인정하기 어렵다는 이유로 위 주장을 배척하였는바, 기록에 비추어 살펴보면, 원심의 위와 같은 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: guaranty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "망인이 연대보증채무자가 아닌 주채무자로 인정할 수 없고" -/
  f1 : w.item = .guaranty

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "위 원고들에게 위와 같은 특별한 사정이 있다는 사실을 인정하기 어렵다" -/
  a1 : ¬ w.principalInsolvent

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Deductible w := by
  apply not_deductible_of_not_resident_rule
  simp only [ResidentDeduction, hf.f1]
  exact fun h => ha.a1 h.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .guaranty }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

namespace I5

/-!
## 쟁점 2003두9886-5 — 보정용

법원의 결론: 그 항목에 관한 과세가액 산정이 적법하다(가산·산입이 정당하거나 공제 부인이 정당하다)
[s18] 원문: "원고들이 제출한 증거만으로는 망인이 위와 같은 채무를 부담하고 있었다는 사실을 인정하기 어렵다는 이유로 위 주장을 배척하였는바, 기록에 비추어 살펴보면, 원심의 위와 같은 판단은 정당하고"

**미증명** (circular): 법원이 판단한 것은 채무를 부담했다는 사실을 인정하기 어렵다는 것뿐이고(s18), 그 문장을 전제(owed = false)로 받으면 공제할 수 없다는 목표가 그대로 나온다. 85누928-1과 같은 까닭이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "망인이 위와 같은 채무를 부담하고 있었다는 사실" -/
  f1 : w.item = .debt

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "망인이 위와 같은 채무를 부담하고 있었다는 사실을 인정하기 어렵다" -/
  a1 : w.owed = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := .debt
    owed := false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I5

end VJK.Gift.EstateBase.Cases.C2003Du9886
