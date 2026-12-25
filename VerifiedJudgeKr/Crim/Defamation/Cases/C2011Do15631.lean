import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2014-03-27 선고 2011도15631 (무고·모욕)

원문: precedent-kr `형사/대법원/대법원_2014-03-27_2011도15631.md` (sha256 `239dc098986a7725…`).
문장 대장: `docs/defamation/ledger/2011도15631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2011Do15631

namespace I1

/-!
## 쟁점 2011도15631-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s17] 원문: "그럼에도 원심은 이와 달리 그 판시와 같은 이유만으로 피해자 개개인에 대한 모욕의 점에 관한 이 부분 공소사실을 유죄로 인정하였으니, 이러한 원심의 판단에는 집단표시에 의한 모욕죄에 관한 법리를 오해한 위법이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 집단표시의 '희석' 판단(피해자 특정) 하나로 닫힌다. 집단 크기·결속력에서 특정 여부를 끌어내는 규칙은 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "경멸적인 표현에 해당한다고 본 원심의 판단은 수긍할 수 있다" -/
  a1 : w.insulting
  /-- [s16] 원문: "비난의 정도가 희석되어 피해자 개개인의 사회적 평가에 영향을 미칠 정도에까지는 이르지 아니하므로" -/
  a2 : ¬ w.identified

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    insulting := True
    identified := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2011Do15631
