import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-10-26 선고 2006도5683 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2006-10-26_2006도5683.md` (sha256 `35448762305ba612…`).
문장 대장: `docs/dui44/ledger/2006도5683.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2006Do5683

namespace I1

/-!
## 쟁점 2006도5683-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "이 사건 공소사실은 그 증명이 없어서 무죄라고 판단하여야 할 것인바"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "2005. 8. 29. 21:00경부터 같은 날 22:30경까지 대전 유성구 궁동에 있는 상호불상의 호프집에서 소주 4~5잔을 마신 후 자신의 승용차를 운전하여 집으로 귀가하다가 음주단속에 적발되어 같은 날 23:26경" -/
  f1 : w.actDate = some 20050829
  /-- [m1] 원문: "구 도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545
  /-- [s7] 원문: "자신의 승용차를 운전하여 집으로 귀가하다가" -/
  f3 : w.vehicle = some .automobile
  /-- [s7] 원문: "자신의 승용차를 운전하여 집으로 귀가하다가" -/
  f4 : w.operation = some .drove

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "0.053%의 호흡측정결과 수치만으로는 합리적 의심을 넘는 충분한 정도로 음주운전의 입증이 있다고 볼 수는 없다" -/
  a1 : ¬ OverLimit w

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  exact not_drunk_of_not_over w ha.a1

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20050829
    lawBefore := some 7545
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨?_⟩⟩
  intro ⟨b, hb, _⟩
  simp [model, World.base] at hb

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2006Do5683
