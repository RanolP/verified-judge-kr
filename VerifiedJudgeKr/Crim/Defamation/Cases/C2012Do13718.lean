import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2014-09-04 선고 2012도13718 (명예훼손(일부예비적죄명:모욕)·저작권법위반)

원문: precedent-kr `형사/대법원/대법원_2014-09-04_2012도13718.md` (sha256 `47a4fa3dadb43b9d…`).
문장 대장: `docs/defamation/ledger/2012도13718.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2012Do13718

namespace I1

/-!
## 쟁점 2012도13718-1 — 보정용

법원의 결론: 그 죄가 성립하지 않는다
[s25] 원문: "그럼에도 원심은 피고인의 이 부분 발언이 허위사실 적시에 의한 명예훼손죄에 해당한다고 판단하였으니, 이러한 원심의 판단에는 형법 제307조 제2항의 허위사실 적시에 의한 명예훼손죄에 대한 법리를 오해하였거나 증거 없이 범죄사실을 인정한 위법이 있고, 이 점을 지적하는 피고인의 상고이유의 주장은 이유 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '허위' 판단(중요 부분 진실 또는 증명 부족)만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "적어도 허위라는 증명이 되었다고 볼 수는 없는 것이다" -/
  a1 : ¬ w.falsityProven

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False }

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2012도13718-2 — 보정용

법원의 결론: 유죄(성립) 판단을 유지하거나 그렇게 판단한다
[s31] 원문: "유죄를 선고한 원심의 판단은 정당하고"

**미증명** (no_facts): 강연을 들은 사람의 범위(공연성)와 고의·위법성 조각 배척을 말하는 구절이 이 부분에 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s29] 원문: "그들의 사회적 가치 내지 평가를 저하시키는 허위사실의 적시라고 할 것이다" -/
  a1 : w.defames
  /-- [s30] 원문: "위 사실이 허위인 점에 대한 인식이 있었다고 할 것이고" -/
  a2 : w.knewFalse
  /-- [s30] 원문: "그와 같이 믿는 데에 정당한 이유가 있었다고 보기도 어렵다" -/
  a3 : ¬ w.beliefReason

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    defames := True
    knewFalse := True
    beliefReason := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2012Do13718
