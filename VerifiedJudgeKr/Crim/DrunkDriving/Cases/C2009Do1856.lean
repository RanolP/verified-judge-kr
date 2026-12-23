import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2010-06-24 선고 2009도1856 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2010-06-24_2009도1856.md` (sha256 `7926246da1d78b5b…`).
문장 대장: `docs/dui44/ledger/2009도1856.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2009Do1856

namespace I1

/-!
## 쟁점 2009도1856-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s13] 원문: "원심이 이와 달리 범죄의 증거가 있다고 판시한 것에는 채증법칙을 위반하여 사실을 오인함으로써 판결 결과에 영향을 미친 잘못이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(2009. 4. 1. 법률 제9580호로 개정되기 전의 것) 제44조 제1항, 제150조 제1호" -/
  f2 : w.lawBefore = some 9580
  /-- [m1] 원문: "구 도로교통법(2009. 4. 1. 법률 제9580호로 개정되기 전의 것) 제44조 제1항, 제150조 제1호" -/
  f3 : w.penalty = some .art150

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인이 혈중알코올 농도 0.05% 이상의 술에 취한 상태에서 자동차를 운전하였다는 공소사실을 인정하기 부족하다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 9580
    penalty := some .art150 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2009Do1856
