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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "분양전환계획서를 제출한 상태였으므로" -/
  f1 : w.basis = some .planFiled

theorem holding (w : World) (hf : Findings w) : w.planWithdrawn ≠ some true → Governs w .act2005 := by
  intro h
  simp [Governs, basisLaw, hf.f1, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .planFiled }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010다92919-2 — 보정용

법원의 결론: 산정기준 초과를 이유로 무효가 되지 않는다
[s43] 원문: "그 분양가격을 반드시 분양전환가격과 동일한 가격으로 정하여 분양하여야 할 의무는 없다"

이 판결이 스스로 세운 법리로 증명함: price_priority_only
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s38] 원문: "분양전환계획서를 제출한 상태였으므로" -/
  f1 : w.basis = some .planFiled
  /-- [s34] 원문: "국민주택기금의 자금을 지원받아 건설된 임대주택으로서" -/
  f2 : w.publicBuilt = some true
  /-- [s34] 원문: "그 임대의무기간이 5년인 사실" -/
  f3 : w.dutyYears = some 5
  /-- [s36] 원문: "공가세대가 발생할 때마다 순차로 선착순 분양을 실시하여, 2008. 4.경부터 원고들과 이 사건 각 분양계약을 체결하게 된 사실" -/
  f4 : w.priorityBuyer = some false

theorem holding (w : World) (hf : Findings w) : w.planWithdrawn ≠ some true → ¬ ExcessVoid w := by
  intro h
  have hg : Governs w .act2005 := by simp [Governs, basisLaw, hf.f1, h]
  have hr := not_regulated_of_nonpriority w hf.f4 (not_thirdRule_of_before2008 w hg (Or.inr rfl))
  rintro (⟨hc, -⟩ | ⟨⟨ht, -⟩ | hn, -⟩)
  · exact hr (Or.inl hc)
  · exact hr (Or.inr ht)
  · exact absurd (governs_unique w hg hn.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .planFiled
    publicBuilt := some true
    dutyYears := some 5
    priorityBuyer := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Civil.RentalConversion.Cases.C2010Da92919
