import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1991-05-14 선고 90누7906 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-05-14_90누7906.md` (sha256 `6fd5959616086cca…`).
문장 대장: `docs/acq7/ledger/90누7906.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C90Nu7906

namespace I1

/-!
## 쟁점 90누7906-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s9] 원문: "피고의 취득세부과처분은 정당하다고 판시한 것은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "이 사건 부동산에 대하여 일단" -/
  f1 : w.subject = .property
  /-- [s9] 원문: "증여를 원인으로 하는" -/
  f2 : w.cause = .gift
  /-- [s9] 원문: "소유권이전등기를 함으로써" -/
  f3 : w.registeredOwn
  /-- [s9] 원문: "그 계약의 합의해제를 이유로 그 등기를 말소한" -/
  f4 : w.postEvent = some .agreedRescission
  /-- [s9] 원문: "그 소유권을 취득한 후 그 계약의 합의해제를 이유로" -/
  f5 : w.postAfter = some true

theorem holding (w : World) (hf : Findings w) : ¬ Excepted w → Liable w ∧ ClaimStands w := by
  intro he
  refine ⟨liable_of_acquired hf.f1 ?_ ?_ he, hf.f5, ?_⟩
  · simp only [Acquired, hf.f2]
    exact Or.inl ⟨hf.f3, by rw [hf.f2]; intro h; cases h⟩
  · simp [NonTaxed, hf.f2]
  · simp only [hf.f4]
    exact Or.inr (Or.inl hf.f3)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    subject := .property
    cause := .gift
    registeredOwn := True
    postEvent := some .agreedRescission
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C90Nu7906
