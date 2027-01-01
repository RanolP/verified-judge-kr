import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2003-01-24 선고 2002도6632 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2003-01-24_2002도6632.md` (sha256 `1ebcf34d86ad0159…`).
문장 대장: `docs/dui44/ledger/2002도6632.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2002Do6632

namespace I1

/-!
## 쟁점 2002도6632-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s9] 원문: "도로교통법 제107조의2 제2호, 제41조 제2항 소정의 음주측정불응죄에 해당한다고 볼 수는 없다고 할 것이다"

이 판결이 스스로 세운 법리로 증명함: sensor_alone
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고인은 이 사건 당일인 2001. 8. 15. 22:16경" -/
  f1 : w.actDate = some 20010815
  /-- [s9] 원문: "도로교통법 제107조의2 제2호, 제41조 제2항 소정의 음주측정불응죄" -/
  f2 : w.penalty = some .art107_2
  /-- [s9] 원문: "경찰관의 호흡측정기에 의한 음주측정 요구에 불응한 사실은 인정되나" -/
  f3 : w.request = some .breathalyzer ∧ w.response = some .refused
  /-- [s9] 원문: "음주운전 일제단속과정의 음주감지기에 의한 시험에서" -/
  f4 : w.checkpoint = true
  /-- [s9] 원문: "음주감지기에 의한 시험에서 음주반응이 나왔음에도" -/
  f5 : w.sensorPositive = true
  /-- [s9] 원문: "피고인의 입에서 술냄새가 나거나 걸음걸이에 특이한 점은 없었다고 진술하고 있을 뿐만 아니라" -/
  f6 : w.looksSober = true

theorem holding (w : World) (hf : Findings w) : ¬ Refusal w := by
  have hs : ¬ Suspicion w := fun h => h.2 ⟨by simp [Std05, byVersion, OldPenalty, hf.f1], hf.f4, hf.f5, hf.f6⟩
  refine not_refusal_of_not_subject w ?_
  simp [RefusalSubject, Art109Era, byVersion, hf.f1, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20010815
    penalty := some .art107_2
    request := some .breathalyzer
    response := some .refused
    checkpoint := true
    sensorPositive := true
    looksSober := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2002Do6632
