import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2022-04-14 선고 2021도17744 (명예훼손)

원문: precedent-kr `형사/대법원/대법원_2022-04-14_2021도17744.md` (sha256 `0ce1172d0cae1230…`).
문장 대장: `docs/defamation/ledger/2021도17744.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2021Do17744

namespace I1

/-!
## 쟁점 2021도17744-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s13] 원문: "그럼에도 원심이 공소사실을 유죄로 인정한 것에는 명예훼손죄의 고의와 사실의 적시에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있고, 이를 지적하는 상고이유 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '고의'·'사실 적시' 판단으로만 닫힌다. 직원 5명 앞 발언 사실은 그 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "명예를 훼손한다는 고의를 가지고 그와 같은 발언을 하였다기보다는" -/
  a1 : ¬ w.intent
  /-- [s11] 원문: "명예훼손죄에서 말하는 사실의 적시라고 단정할 수 없다" -/
  a2 : ¬ w.factStated

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    intent := False
    factStated := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2021Do17744
