import VerifiedJudgeKr.NTS.GoodFaith.Rules

/-!
# 대법원 2003-09-05 선고 2001두10837 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-09-05_2001두10837.md` (sha256 `48e66134fb032b2f…`).
문장 대장: `docs/nts15/ledger/2001두10837.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.GoodFaith.Cases.C2001Du10837

namespace I1

/-!
## 쟁점 2001두10837-1 — 보정용

법원의 결론: 원칙 위반이 아니다
[s14] 원문: "원심의 위와 같은 인정과 판단은 옳고"

이 판결이 스스로 세운 법리로 증명함: statement_not_practice
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "원고가 비과세의 관행이 성립되었다는 근거로 제시하는 국세청장의 견해 표명만으로는" -/
  f1 : w.practiceGrounds = [.statement]

theorem holding (w : World) (hf : Findings w) : ¬ PracticeBreach w := by
  exact no_practice_of_statement_only w (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    practiceGrounds := [.statement] }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.GoodFaith.Cases.C2001Du10837
