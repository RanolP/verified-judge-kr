import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2005-02-25 선고 2004도8387 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2005-02-25_2004도8387.md` (sha256 `6d8d7af5b0dc6113…`).
문장 대장: `docs/dui44/ledger/2004도8387.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2004Do8387

namespace I1

/-!
## 쟁점 2004도8387-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s8] 원문: "원심의 위와 같은 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제107조의2 제1호" -/
  f3 : w.penalty = some .art107_2
  /-- [s8] 원문: "운전 당시의 혈중 알코올농도가 0.0517%라고 인정한 다음" -/
  f4 : ∃ b, w.bac = some b ∧ 51 ≤ b
  /-- [s8] 원문: "술에 취한 상태에서 자동차를 운전하였다는 공소사실을 유죄로 판단하였는바" -/
  f5 : w.vehicle = some .automobile
  /-- [s8] 원문: "피고인이 음주단속 경찰관에게 적발되어 운전 직후 실시한 호흡측정기에 의한 음주측정결과" -/
  f6 : w.operation = some .drove

theorem holding (w : World) (hf : Findings w) : OverLimit w := by
  obtain ⟨b, hb, h⟩ := hf.f4
  refine overLimit_of_std05 w b ?_ hb (by omega)
  simp [Std05, byVersion, OldPenalty, hf.f1, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    bac := some 51
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2004Do8387
