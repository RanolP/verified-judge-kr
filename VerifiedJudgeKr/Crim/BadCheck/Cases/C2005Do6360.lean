import VerifiedJudgeKr.Crim.BadCheck.Rules

/-!
# 대법원 2007-05-11 선고 2005도6360 (부정수표단속법위반)

원문: precedent-kr `형사/대법원/대법원_2007-05-11_2005도6360.md` (sha256 `bdd352191cfa858f…`).
문장 대장: `docs/badcheck2/ledger/2005도6360.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.BadCheck.Cases.C2005Do6360

namespace I1

/-!
## 쟁점 2005도6360-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s12] 원문: "심리를 다하지 않음으로써 판결 결과에 영향을 미친 위법"

**미증명** (court_undetermined): 대법원은 명의차용인도 발행명의인과 공모하면 주체가 된다고 하고, 공모 여부를 심리하라며 파기환송했다. 공모 여부는 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "부정수표단속법 제4조" -/
  f1 : w.charge = .falseReport
  /-- [s10] 원문: "명의차용인에 불과하여" -/
  f2 : w.reporter = some .borrower

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    charge := .falseReport
    reporter := some .borrower }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.BadCheck.Cases.C2005Do6360
