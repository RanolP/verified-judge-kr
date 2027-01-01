import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-05-26 선고 2005도7528 (도로교통법위반(음주운전)·범인도피교사)

원문: precedent-kr `형사/대법원/대법원_2006-05-26_2005도7528.md` (sha256 `3f2312a716a595b8…`).
문장 대장: `docs/dui44/ledger/2005도7528.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do7528

namespace I1

/-!
## 쟁점 2005도7528-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s11] 원문: "원심의 증거취사와 사실인정 및 판단은 수긍할 수 있고"

**미증명** (circular): 다툰 것은 측정치 0.058%로 0.05% 이상을 인정할 수 있는지 하나다(s10, s11). 물로 입을 헹구게 하지 않은 점, 불대 하나로 5회 연속 측정한 점, 두 수치가 0.021% 차이 난 점을 종합해 부족하다고 했는데, 기준치를 0.008% 넘는 수치에 대해 말하는 규칙이 없다(입 헹구기 규칙은 기준치 이하의 수치에만 선다). 그 판단(¬ OverLimit w)을 전제로 받으면 결론까지 규칙이 하는 일이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "피고인이 음주운전의 법정 최저 기준치인 혈중알코올농도 0.05% 이상의 상태에서 자동차를 운전하였다고 단정할 수 없고, 달리 이를 인정할 만한 증거가 없다" -/
  a1 : ¬ OverLimit w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, OverLimit, BacAtLeast]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do7528
