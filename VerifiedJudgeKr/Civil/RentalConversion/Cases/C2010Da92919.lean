import VerifiedJudgeKr.Civil.RentalConversion.Rules

/-!
# 대법원 2011-04-14 선고 2010다92919 (부당 이득 반환)

원문: precedent-kr `민사/대법원/대법원_2011-04-14_2010다92919.md` (sha256 `634af072acabe1d1…`).
문장 대장: `docs/rent21/ledger/2010다92919.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RentalConversion.Cases.C2010Da92919

namespace I1

/-!
## 쟁점 2010다92919-1 — 보정용

법원의 결론: 그 법이 적용된다
[s41] 원문: "구법 제15조가 적용되어야 한다"

**미증명** (no_facts): 원고들의 분양계약 시기가 "2008. 4.경부터"로만 적혀 있어 convDate를 채울 수 없고, 적용 법이 다툰 점이라 citedLaw나 Governs를 전제로 받으면 순환이다. 계획서 제출 사실만으로는 분양전환 시기가 2005. 7. 13. 이후이고 pending2021이 아니면 구법(act2005)이라는 데까지 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "분양전환계획서를 제출한 상태였으므로" -/
  f1 : w.oldPlanFiled = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.pending2021 ≠ some true → ∀ d, w.convDate = some d → 20050713 ≤ d → Governs w .act2005 := by
  intro hp d hd h
  have e : lawAt w d = some .act2005 := by
    have h1 : ¬ d < 19940401 := by simp only [Date] at *; omega
    have h2 : ¬ d < 20050713 := by simp only [Date] at *; omega
    simp [lawAt, h1, h2, hf.f1]
  simp [Governs, hp, hd, e]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldPlanFiled := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다92919-2 — 보정용

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s43] 원문: "그 분양가격을 반드시 분양전환가격과 동일한 가격으로 정하여 분양하여야 할 의무는 없다"

**미증명** (no_facts): 신법 제21조가 적용되는지가 다툰 점이라 적용 법을 전제로 받을 수 없고, 계약 시기가 "2008. 4.경부터"로만 적혀 있어 날짜로도 정해지지 않는다. 분양전환 시기가 2005. 7. 13. 이후이고 pending2021이 아니면 가격 상한을 받지 않는다는 데까지 증명된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "분양전환계획서를 제출한 상태였으므로" -/
  f1 : w.oldPlanFiled = some true
  /-- [s34] 원문: "국민주택기금의 자금을 지원받아 건설된 임대주택으로서" -/
  f2 : w.publicBuilt = some true
  /-- [s34] 원문: "그 임대의무기간이 5년인 사실" -/
  f3 : w.dutyYears = some 5
  /-- [s36] 원문: "공가세대가 발생할 때마다 순차로 선착순 분양을 실시하여, 2008. 4.경부터 원고들과 이 사건 각 분양계약을 체결하게 된 사실" -/
  f4 : w.priorityBuyer = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.pending2021 ≠ some true → ∀ d, w.convDate = some d → 20050713 ≤ d → ¬ PriceRegulated w := by
  intro hp d hd h
  have e : lawAt w d = some .act2005 := by
    have h1 : ¬ d < 19940401 := by simp only [Date] at *; omega
    have h2 : ¬ d < 20050713 := by simp only [Date] at *; omega
    simp [lawAt, h1, h2, hf.f1]
  have g : Governs w .act2005 := by simp [Governs, hp, hd, e]
  exact not_regulated_of_nonpriority w g (by decide) hf.f4 (fun k => absurd k (by decide))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    oldPlanFiled := some true
    publicBuilt := some true
    dutyYears := some 5
    priorityBuyer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2010Da92919
