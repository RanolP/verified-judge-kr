import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2008-11-27 선고 2008도6728 (업무방해·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2008-11-27_2008도6728.md` (sha256 `a7e4c77cc6d81fa0…`).
문장 대장: `docs/defamation/ledger/2008도6728.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2008Do6728

namespace I1

/-!
## 쟁점 2008도6728-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s9] 원문: "이 부분 공소사실을 무죄로 인정한 제1심판결을 그대로 유지하였는바, 위 법리 및 기록에 의하여 살펴보면, 원심의 조치는 정당하고, 상고이유의 주장과 같이 채증법칙을 위반하거나, 명예훼손죄에 관한 법리를 오해한 위법 등이 없다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '명예훼손적 표현' 판단과 증거 부족만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "사회적 가치 내지 평가가 침해될 가능성이 있는 명예훼손적 표현이라고 볼 수 없을" -/
  a1 : ¬ w.defames

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defames := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2008Do6728
