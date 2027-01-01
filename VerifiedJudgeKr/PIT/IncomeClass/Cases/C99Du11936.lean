import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2001-06-29 선고 99두11936 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2001-06-29_99두11936.md` (sha256 `4a7a435ffcd28221…`).
문장 대장: `docs/pit20/ledger/99두11936.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C99Du11936

namespace I1

/-!
## 쟁점 99두11936-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s10] 원문: "이 사건 각 준소비대차상의 이자를 지연손해금으로 보아 기타소득에 해당한다고 할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: agreed_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "그 변제기에 이르러 변제기까지의 이자를 받지 않기로 다시 약정하였다" -/
  f1 : w.payment = some .agreedInterestWithinMaturity
  /-- [s14] 원문: "가장행위라는 피고의 주장에 대하여 이를 인정할 아무런 증거가 없다" -/
  f2 : w.shamNotProven = true

theorem holding (w : World) (hf : Findings w) : InterestIncome w ∧ ¬ ContractDamages w := by
  refine ⟨Or.inr ⟨hf.f1, hf.f2⟩, fun h => ?_⟩
  rcases h.2.2 with h1 | h1
  · exact absurd (hf.f1.symm.trans h1) (by decide)
  · exact absurd (hf.f1.symm.trans h1.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    payment := some .agreedInterestWithinMaturity,
    shamNotProven := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C99Du11936
