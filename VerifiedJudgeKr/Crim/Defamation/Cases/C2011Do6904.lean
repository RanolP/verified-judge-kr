import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2011-08-18 선고 2011도6904 (공직선거법위반·명예훼손·무고·정보통신망이용촉진및정보보호등에관한법률위반(명예훼손))

원문: precedent-kr `형사/대법원/대법원_2011-08-18_2011도6904.md` (sha256 `02f405ed59d3157f…`).
문장 대장: `docs/defamation/ledger/2011도6904.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2011Do6904

namespace I1

/-!
## 쟁점 2011도6904-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s14] 원문: "그럼에도 불구하고 원심이 그 판시와 같은 이유만으로 피고인이 이 사건 문자메시지를 발송한 행위에 대하여 △△지청장 또는 △△지청 구성원의 인격적 가치에 대한 사회적 평가를 저하시킬 만한 성질의 사실을 적시한 것이라고 판단한 것에는 명예훼손죄에 있어서 사실의 적시에 관한 법리 등을 오해하여 판결 결과에 영향을 미친 위법이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '구체적 사실의 적시' 판단 하나로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "구체적인 사실의 적시가 있다고 볼 수는 없다" -/
  a1 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2011Do6904
