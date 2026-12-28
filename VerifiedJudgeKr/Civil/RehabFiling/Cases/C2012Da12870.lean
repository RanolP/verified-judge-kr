import VerifiedJudgeKr.Civil.RehabFiling.Rules

/-!
# 대법원 2013-10-11 선고 2012다12870 (손해배상)

원문: precedent-kr `민사/대법원/대법원_2013-10-11_2012다12870.md` (sha256 `3a66e3a75f3c3c3e…`).
문장 대장: `docs/rehab152/ledger/2012다12870.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.RehabFiling.Cases.C2012Da12870

namespace I1

/-!
## 쟁점 2012다12870-1 — 검증용(사후 검증)

법원의 결론: 공익채권이다
[s46] 원문: "휴업수당청구권은 채무자회생법에서 정한 공익채권에 해당한다"

**미증명** (rule_gap): 순환. 유일한 다툼은 휴업수당이 제179조 제1항 제10호의 임금인지이다. 법원의 판단("임금의 일종으로 보아야 하므로")을 w.wage = true로 받으면 결론을 그대로 받는 것이 된다. 규칙에는 근로기준법 제46조 제1항의 휴업수당이 임금에 해당한다는 법리가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s46] 원문: "휴업수당청구권은 채무자회생법에서 정한 공익채권에 해당한다" -/
  f1 : w.act = .drba

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := .drba }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.RehabFiling.Cases.C2012Da12870
