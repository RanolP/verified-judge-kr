import VerifiedJudgeKr.LocalTax.Acquisition.Rules

/-!
# 대법원 1996-02-09 선고 95누12750 (취득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-02-09_95누12750.md` (sha256 `9a006a3a2d586ff8…`).
문장 대장: `docs/acq7/ledger/95누12750.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.Acquisition.Cases.C95Nu12750

namespace I1

/-!
## 쟁점 95누12750-1 — hold-out(사후 검증)

법원의 결론: 다툼이 된 행위로 취득세 납세의무가 성립한다
[s13] 원문: "같은 취지의 원심판단은 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "이 사건 토지를 매수하고" -/
  f1 : w.cause = .sale
  /-- [s12] 원문: "원고 명의로 소유권이전등기를 마침으로써" -/
  f2 : w.registeredOwn
  /-- [s12] 원문: "매매계약을 합의해제하는 형식을 취하여" -/
  f3 : w.postEvent = some .agreedRescission
  /-- [s12] 원문: "그 후 이 사건 토지에 관한 매매계약을 합의해제하는 형식을 취하여 소유권이전등기를 말소하였다고 하여" -/
  f4 : w.postAfter = some true

theorem holding (w : World) (hf : Findings w) : Acquired w ∧ ClaimStands w := by
  refine ⟨?_, hf.f4, ?_⟩
  · simp only [Acquired, hf.f1]
    exact Or.inl ⟨hf.f2, by rw [hf.f1]; intro h; cases h⟩
  · simp only [hf.f3]
    exact Or.inr (Or.inl hf.f2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    cause := .sale
    registeredOwn := True
    postEvent := some .agreedRescission
    postAfter := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.LocalTax.Acquisition.Cases.C95Nu12750
