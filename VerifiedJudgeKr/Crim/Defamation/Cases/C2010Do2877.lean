import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2010-10-28 선고 2010도2877 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2010-10-28_2010도2877.md` (sha256 `923246f86588b3d1…`).
문장 대장: `docs/defamation/ledger/2010도2877.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2010Do2877

namespace I1

/-!
## 쟁점 2010도2877-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s10] 원문: "원심의 위와 같은 조치는 정당하고"

**미증명** (rule_gap): [판단만으로 닫힘] 전파가능성 인식·용인의 증명 부족 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "전파가능성에 관한 인식 및 용인의 의사가 있었다는 점이 증명되었다고 볼 수 없다" -/
  a1 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    intent := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2010도2877-2 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "원심의 위와 같은 조치는 정당하고"

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '고의' 부정 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "명예훼손의 고의가 있음을 인정할 수 없다" -/
  a1 : ¬ w.intent

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    intent := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2010Do2877
