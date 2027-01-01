import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 1991-12-10 선고 91누5303 (갑종근로소득세등부과처분무효확인)

원문: precedent-kr `세무/대법원/대법원_1991-12-10_91누5303.md` (sha256 `a14c91c442f45c88…`).
문장 대장: `docs/cit67/ledger/91누5303.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C91Nu5303

namespace I1

/-!
## 쟁점 91누5303-1 — hold-out(사후 검증)

법원의 결론: 처분(과세)을 적법하다고 보았다
[s10] 원문: "법인세법상 소외 회사의 수익이 될 수 없다고 판단하였음은 필경 법인의 소득에 관한 법리를 오해하였다 할 것이고"

이 판결이 스스로 세운 법리로 증명함: invalid_cause_income, omitted_borrowing
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "부외부채의 상대계정인 현금이 소외 회사의 장부에 기장되지 아니한 이상" -/
  f1 : w.booking = some .omittedBorrowing
  /-- [s8] 원문: "소외 회사의 차입금 또는 부금 명목으로 모두 약112억 상당을 교부받아" -/
  f2 : w.borrowedInName = some true
  /-- [s8] 원문: "상호신용금고법 제17조 소정의 제한과 절차를 위배하여" -/
  f3 : w.causeBreached = some true

theorem holding (w : World) (hf : Findings w) : RevenueDespiteBreach w ∧ (¬ w.retained → Outflowed w) := by
  exact ⟨⟨⟨hf.f2, hf.f1⟩, hf.f3⟩, fun h => Or.inl ⟨Or.inr (Or.inl hf.f1), h⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .omittedBorrowing
    borrowedInName := some true
    causeBreached := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C91Nu5303
