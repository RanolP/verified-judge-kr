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

이 판결이 스스로 세운 법리로 증명함: answer_to_question
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "피고인에게 그와 같은 말을 한 적이 있는지 그리고 그에 관한 증거가 있는지 해명을 요구하였고" -/
  f1 : w.askedIfTrue
  /-- [s13] 원문: "피고인은 이에 대한 답을 하는 차원에서 이 부분 공소사실 기재와 같은 발언을 하였던 것으로 보이며" -/
  f2 : w.saidInAnswer

theorem holding (w : World) (hf : Findings w) : ¬ w.talkWithIntent → ¬ G307Fact w ∧ ¬ G307False w := by
  intro h
  simp [G307Fact, G307False, Base, Core, DefameIntent, QuestionTalk, hf.f1, hf.f2, h]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    askedIfTrue := True
    saidInAnswer := True }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2010Do2877
