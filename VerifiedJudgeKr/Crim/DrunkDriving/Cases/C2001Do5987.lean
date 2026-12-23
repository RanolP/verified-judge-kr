import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2002-06-14 선고 2001도5987 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2002-06-14_2001도5987.md` (sha256 `27b55714c98a678e…`).
문장 대장: `docs/dui44/ledger/2001도5987.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2001Do5987

namespace I1

/-!
## 쟁점 2001도5987-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s8] 원문: "원심이 같은 취지에서 음주측정불응죄가 성립하지 않는다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: suspicion
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s8] 원문: "경찰관의 호흡측정기에 의한 음주측정 요구에 불응한 사실이 인정되나" -/
  f4 : w.request = some .breathalyzer ∧ w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "술에 취한 상태에 있다고 인정할 만한 상당한 이유가 있었다고 보기는 어려우므로" -/
  a1 : ¬ w.suspicion

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Refusal w := by
  refine not_refusal_of_not_subject w ?_
  simp [RefusalSubject, Art109Era, byVersion, hf.f1, hf.f2, hf.f3, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    request := some .breathalyzer
    response := some .refused }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2001Do5987
