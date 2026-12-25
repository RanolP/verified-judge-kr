import VerifiedJudgeKr.Crim.Defamation.Rules

/-!
# 대법원 2020-08-13 선고 2019도13404 (상해·모욕·명예훼손)

원문: precedent-kr `형사/대법원/대법원_2020-08-13_2019도13404.md` (sha256 `ff07c3ebfb1e7689…`).
문장 대장: `docs/defamation/ledger/2019도13404.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DefamationLedger.Cases.C2019Do13404

namespace I1

/-!
## 쟁점 2019도13404-1 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s67] 원문: "원심이 이와 달리 피고인의 행위에 대하여 형법 제310조의 적용을 부정한 것에는 위 조항에서 정한 위법성 조각사유에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 제310조(진실·공익) 판단만으로 닫힌다. 조합원에게 말하며 판결서를 나눠준 사실은 위법성 조각 결론에서 쓰이지 않는다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s55] 원문: "피해자 공소외 1에 대해 적시한 사실은 진실에 부합하고" -/
  a1 : w.mainPartTrue
  /-- [s60] 원문: "주요한 동기 내지 목적 또한 ‘공공의 이익’을 위한 것이었다고 봄이 타당하다" -/
  a2 : w.publicInterest

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    mainPartTrue := True
    publicInterest := True }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2019도13404-2 — 검증용(사후 검증)

법원의 결론: 그 죄가 성립하지 않는다
[s73] 원문: "원심이 이와 달리 피고인이 이 사건 발언을 통해 피해자 공소외 3에 대해 적시한 사실이 허위이고, 그 사실이 허위라는 것을 피고인이 인식하였다고 본 것에는 형법 제307조 제2항에서 정한 허위사실 적시에 의한 명예훼손죄의 증명책임 및 유죄의 인정에 필요한 증명의 정도 등에 관한 법리를 오해하여 필요한 심리를 다하지 아니함으로써 판결에 영향을 미친 잘못이 있다."

**미증명** (rule_gap): [판단만으로 닫힘] 다툼인 '허위'·'허위 인식' 증명 부족 판단만으로 닫힌다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s69] 원문: "허위임을 인식하였다는 점이 합리적 의심을 할 여지가 없을 정도로 증명되었다고 볼 수 없다" -/
  a1 : ¬ w.falsityProven
  /-- [s69] 원문: "허위임을 인식하였다는 점이 합리적 의심을 할 여지가 없을 정도로 증명되었다고 볼 수 없다" -/
  a2 : ¬ w.knewFalse

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    falsityProven := False
    knewFalse := False }

theorem consistent : Assessments model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DefamationLedger.Cases.C2019Do13404
