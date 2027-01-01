import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 1991-12-24 선고 91누384 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-12-24_91누384.md` (sha256 `b87a81d85d5ee244…`).
문장 대장: `docs/pit20/ledger/91누384.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C91Nu384

namespace I1

/-!
## 쟁점 91누384-1 — hold-out(사후 검증)

법원의 결론: 과세(원천징수)의 소득 구분이 위법하다
[s48] 원문: "과세처분은 위법한 것이라고 판단한 것은 정당한 것으로 수긍이 된다"

이 판결이 스스로 세운 법리로 증명함: finance_interest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "금융업을 영위하는 내국법인인 소외 신용보증기금" -/
  f1 : w.industry = some .finance
  /-- [s9] 원문: "그에 대한 이자를 각기 지급받았다" -/
  f2 : w.payment = some .bondOrDepositInterest

theorem holding (w : World) (hf : Findings w) : BusinessIncome w ∧ ¬ InterestIncome w := by
  refine ⟨Or.inr (Or.inl ⟨hf.f1, hf.f2⟩), fun h => ?_⟩
  rcases h with h1 | h1
  · exact h1.2 hf.f1
  · exact absurd (hf.f2.symm.trans h1.1) (by decide)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    industry := some .finance
    payment := some .bondOrDepositInterest }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C91Nu384
