import VerifiedJudgeKr.NTS.Penalty.Rules

/-!
# 대법원 2017-07-11 선고 2017두36885 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-07-11_2017두36885.md` (sha256 `859091cc28138579…`).
문장 대장: `docs/nts48/ledger/2017두36885.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Penalty.Cases.C2017Du36885

namespace I3

/-!
## 쟁점 2017두36885-3 — 검증용(사후 검증)

법원의 결론: 가산세를 부과할 수 없다
[s31] 원문: "비난할 수 없는 정당한 사유가 있다고 봄이 타당하다"

**미증명** (rule_gap): 다툼: 파산관재인 보수를 사업소득으로 신고하지 않은 것에 정당한 사유가 있는가. 판결문에서 결론을 가르는 것은 정당한 사유에 관한 이 사건 판단 자체뿐이고, 그보다 낮은 사실·판단에서 결론을 끌어내는 일반 법리가 없다. 그 판단을 전제로 받으면 순환이다. 견해 대립 사실은 옮겼으나 견해 대립만으로 정당한 사유가 된다는 법리는 없고, "지나치게 가혹하다"(s30)는 결론과 같은 판단이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s27] 원문: "원고는 2002년 이후부터 줄곧 기타소득으로 신고하였고" -/
  f1 : w.reportedShort = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "세법 해석상 견해의 대립이 있었고" -/
  a1 : w.viewConflict

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    reportedShort := true
    viewConflict := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS.Penalty.Cases.C2017Du36885
