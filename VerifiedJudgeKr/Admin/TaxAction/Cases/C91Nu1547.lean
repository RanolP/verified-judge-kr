import VerifiedJudgeKr.Admin.TaxAction.Rules

/-!
# 대법원 1991-10-08 선고 91누1547 (증여세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1991-10-08_91누1547.md` (sha256 `46c27745c8198a4f…`).
문장 대장: `docs/adm19/ledger/91누1547.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.TaxAction.Ledger.Cases.C91Nu1547

namespace I1

/-!
## 쟁점 91누1547-1 — hold-out(사후 검증)

법원의 결론: 그 행위(부분)는 항고소송의 대상이 된다
[s8] 원문: "원심이 1988.3.16.자 경정처분을 쟁송대상으로 삼아 전체로서의 과세표준과 세액에 대하여 판단하고 있음은 위의 견해에 따른 것으로서 정당하다"

이 판결이 스스로 세운 법리로 증명함: absorb, contest_first
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "1988.3.16.자 경정처분을 쟁송대상으로" -/
  f1 : w.act = some (.determination .second)
  /-- [s8] 원문: "과세표준과 세액을 증액하는 경정처분" -/
  f2 : w.secondRaises = some true

theorem holding (w : World) (hf : Findings w) : Reviewable w ∧ CanContestFirst w := by
  exact ⟨.increase hf.f1 (.stated hf.f2), hf.f1, .stated hf.f2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    act := some (.determination .second)
    secondRaises := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.TaxAction.Ledger.Cases.C91Nu1547
