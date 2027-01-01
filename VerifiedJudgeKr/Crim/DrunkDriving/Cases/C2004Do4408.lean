import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2004-09-24 선고 2004도4408 (도로교통법위반(음주운전)·도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2004-09-24_2004도4408.md` (sha256 `6e42a8b2be61a7eb…`).
문장 대장: `docs/dui44/ledger/2004도4408.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2004Do4408

namespace I1

/-!
## 쟁점 2004도4408-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s7] 원문: "피고인에 대하여 무죄를 선고한 제1심판결을 그대로 유지하였는바, 위에서 본 법리와 기록에 비추어 살펴보면 원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍되고"

**미증명** (circular): 상고심에서 다툰 것은 운전 당시 농도가 0.05%를 넘는다고 인정할 수 있는지 하나다(채증법칙·법리오해, s7). 판결문은 측정치도 계산값도 적지 않고 "위드마크 공식을 적용하여 계산해 보더라도 0.05%가 넘는다는 결과는 산출되지 않고"라고만 하므로, 그 판단(¬ OverLimit w)을 전제로 받으면 결론까지 규칙이 하는 일이 없다.
-/

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s7] 원문: "위드마크 공식을 적용하여 계산해 보더라도 피고인의 이 사건 운전 당시의 혈중알코올농도가 0.05%가 넘는다는 결과는 산출되지 않고, 이는 이 사건 운전 당시 피고인이 술을 마신 것 같지는 않았다는 1심증인 공소외 1의 진술에 의하여도 뒷받침된다 할 것이며, 그 밖에 이를 인정할 증거가 없다" -/
  a1 : ¬ OverLimit w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Assessments model := by
  refine ⟨?_⟩ <;> simp [model, World.base, OverLimit, BacAtLeast]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2004Do4408
