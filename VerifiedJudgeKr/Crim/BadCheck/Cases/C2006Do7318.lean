import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2007-03-15 선고 2006도7318 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2007-03-15_2006도7318.md` (sha256 `439a8d75ec423ae8…`).
문장 대장: `docs/badcheck2/ledger/2006도7318.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2006Do7318

namespace I1

/-!
## 쟁점 2006도7318-1 — 검증용(사후 검증)

법원의 결론: 그 조항의 죄가 성립하지 않는다
[s18] 원문: "부정수표단속법 제4조 위반죄가 성립되지 않는다고 한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: false_report_subject
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "부정수표단속법 제4조 위반죄" -/
  f1 : w.charge = .falseReport
  /-- [s15] 원문: "이 사건 수표의 명의차용인인 피고인" -/
  f2 : w.reporter = some .borrower

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "허위신고의 고의 없는" -/
  a1 : ¬ w.conspired

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Offense w := by
  exact not_offense_of_not_subject w hf.f1 (by simp [ReportSubject, hf.f2, ha.a1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    reporter := some .borrower }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2006Do7318
