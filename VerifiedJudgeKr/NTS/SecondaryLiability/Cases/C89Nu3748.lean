import VerifiedJudgeKr.NTS.SecondaryLiability.Rules

/-!
# 대법원 1989-11-28 선고 89누3748 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1989-11-28_89누3748.md` (sha256 `e46c892c578b9856…`).
문장 대장: `docs/nts39/ledger/89누3748.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.SecondaryLiability.Cases.C89Nu3748

namespace I1

/-!
## 쟁점 89누3748-1 — hold-out(사후 검증)

법원의 결론: 제2차 납세의무를 지지 않는다
[s18] 원문: "원고를 제2차 납세의무자로 지정하여서 한 이 사건 각 부과처분을 위법하다고 판단한 것은 위와 같은 취지에 따른 것으로서 옳고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "위 납세의무성립일 현재 위 합병회사의 사원이 아닌 원고" -/
  f1 : w.role = .other
  /-- [s17] 원문: "1983.12.2. 소외 대봉특수산업주식회사에 합병되어 같은날 합병등기가 되었으므로 이 사건 법인세, 부가가치세등의 납세의무성립일은 위 같은 날이라고 볼 것인데" -/
  f2 : w.accrualDate = 19831202

theorem holding (w : World) (hf : Findings w) : ¬ Liable39 w := by
  apply not_liable39_of_not_obligor
  exact not_obligor_of_role w (by simp [hf.f1]) (by simp [EligibleRole, hf.f1]) (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accrualDate := 19831202 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.SecondaryLiability.Cases.C89Nu3748
