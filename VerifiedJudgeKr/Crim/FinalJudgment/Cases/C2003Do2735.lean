import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2003-11-14 선고 2003도2735 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2003-11-14_2003도2735.md` (sha256 `f0e82e67af919892…`).
문장 대장: `docs/jeop326/ledger/2003도2735.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2003Do2735

namespace I1

/-!
## 쟁점 2003도2735-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s17] 원문: "추후 제출된 공소장에 의한 적법한 공소제기에 기하여 실체심리를 진행하였으므로 이에 기하여 유·무죄의 실체판단을 하였어야 할 것임에도 불구하고"

**미증명** (rule_gap): 법원이 뒤집은 것은 "기록송부만으로 한 공소제기가 제327조 제2호의 무효"라는 판단이다. 규칙은 공소제기의 불성립(Unfiled)만 두고 불성립과 무효의 관계를 정하지 않는다. 뒤에 공소장이 제출되어 공소제기가 성립했다는 점만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "검사는 2003. 1. 21. 피고인에 대하여 벌금 50,000원의 형을 구하는 약식명령을 청구하는 공소장을 제출하였고" -/
  f1 : w.indictmentFiled = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : ¬ Unfiled w := by
  simp [Unfiled, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    indictmentFiled := some true }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2003Do2735
