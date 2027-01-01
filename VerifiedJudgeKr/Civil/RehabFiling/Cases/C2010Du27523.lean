import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2012-03-22 선고 2010두27523 (부가가치세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-03-22_2010두27523.md` (sha256 `095aa4f51f3e3ba8…`).
문장 대장: `docs/rehab152/ledger/2010두27523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2010Du27523

namespace I1

/-!
## 쟁점 2010두27523-1 — 보정용

법원의 결론: 회생채권(정리채권)이다
[s22] 원문: "위 각 부가가치세 채권은 회생채권에 해당하고"

이 판결이 스스로 세운 법리로 증명함: statutory_due
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s21] 원문: "2007. 1. 9. 회생절차개시결정을 받았고" -/
  f1 : w.commence = some 20070109
  /-- [s22] 원문: "2005년 제1기분 각 부가가치세" -/
  f2 : w.taxItem = some .vat
  /-- [s22] 원문: "2005년 제1기분 각 부가가치세" -/
  f3 : w.cause = some .taxPeriod
  /-- [s22] 원문: "2005년 제1기분 각 부가가치세의 법정납부기한은 과세기간 종료 후 25일째가 되는 2004. 1. 25.과 2005. 1. 25. 및 2005. 7. 25.로서" -/
  f4 : w.causeOn = some 20050630
  /-- [s22] 원문: "2005년 제1기분 각 부가가치세의 법정납부기한은 과세기간 종료 후 25일째가 되는 2004. 1. 25.과 2005. 1. 25. 및 2005. 7. 25.로서" -/
  f5 : w.dueOn = some (.statutory 20050725)

theorem holding (w : World) (hf : Findings w) : Rehab118 w ∧ ¬ TaxCommon w := by
  refine ⟨?_, ?_⟩
  · simp only [Rehab118, hf.f3, CauseBefore, hf.f4, hf.f1, Before]
    exact Or.inl (by decide)
  · rintro ⟨_, h⟩
    simp only [NotDue, hf.f5, hf.f1, Due.date] at h
    rcases h with h | ⟨h, _⟩ <;> revert h <;> decide

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    commence := some 20070109
    cause := some .taxPeriod
    causeOn := some 20050630
    taxItem := some .vat
    dueOn := some (.statutory 20050725) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2010Du27523
