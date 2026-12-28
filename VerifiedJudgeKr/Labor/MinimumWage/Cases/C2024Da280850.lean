import VerifiedJudgeKr.Labor.MinimumWage.Rules

/-!
# 대법원 2025-02-20 선고 2024다280850 (임금·미납금)

원문: precedent-kr `민사/대법원/대법원_2025-02-20_2024다280850_280867.md` (sha256 `7decd25bff339ff6…`).
문장 대장: `docs/minwage6/ledger/2024다280850.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.MinimumWage.Cases.C2024Da280850

namespace I1

/-!
## 쟁점 2024다280850-1 — 검증용(사후 검증)

법원의 결론: 그 임금은 비교대상 임금에 산입되지 않는다
[s12] 원문: "이러한 야간근로수당은 소정근로시간 또는 근로일에 대하여 지급하는 임금 외의 임금에 해당하므로, 비교대상 임금에 산입되지 않는다고 보아야 한다"

**미증명** (no_facts): 항목의 내용(야간근로 가산임금)은 사실로 옮겼으나, 목표 ItemExcluded가 요구하는 특례조항의 적용 여부(TaxiRule 또는 NoTaxiRule)를 정할 사업장 소재지와 근로 기간의 구절이 없다. 원고들이 택시운전근로자라는 말도 인정사실 문장에는 없고 판시사항과 법령 문장에만 있다. 특례조항이 적용되든 안 되든, 2019. 1. 1. 전이든 뒤든 산입되지 않는다는 것까지는 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "해당 일(야간근로일) 중 1일 2시간에 대하여 0.5의 가산율을 곱하는 방식으로 야간근로수당을 산정해 지급하여 왔다" -/
  f1 : w.item = some ⟨.overtime, none, none⟩

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ∃ p, w.item = some p ∧ treatTaxi p = .excluded ∧ ∀ e, treatGeneral e p = .excluded := by
  exact ⟨_, hf.f1, rfl, fun e => by cases e <;> rfl⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := some ⟨.overtime, none, none⟩ }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2024다280850-2 — 검증용(사후 검증)

법원의 결론: 그 시간은 최저임금액 이상을 지급해야 하는 시간이 아니다
[s16] 원문: "원고들의 근로일수가 만근일을 초과하더라도 만근일의 범위 내에서 근로일수를 인정하는 것이 타당하다고 판단하였다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "원고들의 근로일수가 만근일을 초과하더라도" -/
  f1 : w.hourKind = some .extraDay

theorem holding (w : World) (hf : Findings w) : HourNotPayable w := by
  exact Or.inr (Or.inr hf.f1)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    hourKind := some .extraDay }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Labor.MinimumWage.Cases.C2024Da280850
