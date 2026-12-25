import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2017-04-07 선고 2016도11215 (명예훼손·업무방해)

원문: precedent-kr `형사/대법원/대법원_2017-04-07_2016도11215.md` (sha256 `1dccfcfdc60a9002…`).
문장 대장: `docs/defamation/ledger/2016도11215.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2016Do11215

namespace I1

/-!
## 쟁점 2016도11215-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s29] 원문: "그럼에도 원심은 그 판시와 같은 이유만으로 피고인이 허위사실을 적시, 유포하여 피해자들이 운영하는 병원의 명예를 훼손하고 동시에 피해자들이 운영하는 병원 운영 업무를 방해하였다고 판단하였다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '허위' 증명 부족 판단 하나로 닫힌다. 인정된 진료 경과는 규칙에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s25] 원문: "피고인이 피켓에 적은 사실이 허위라고 단정하기 어렵다" -/
  a1 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DefamationLedger.Cases.C2016Do11215
