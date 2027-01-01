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

이 판결이 스스로 세운 법리로 증명함: sensor_alone
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제107조의2 제2호" -/
  f3 : w.penalty = some .art107_2
  /-- [s8] 원문: "경찰관의 호흡측정기에 의한 음주측정 요구에 불응한 사실이 인정되나" -/
  f4 : w.request = some .breathalyzer ∧ w.response = some .refused
  /-- [s8] 원문: "음주운전 일제단속과정의 음주감지기에 의한 시험에서" -/
  f5 : w.checkpoint = true
  /-- [s8] 원문: "음주감지기에 의한 시험에서 음주반응이 나타났음에도" -/
  f6 : w.sensorPositive = true
  /-- [s8] 원문: "주취운전자 정황진술보고서에는 음주측정요구 당시 피고인의 언행상태, 보행상태, 혈색이 모두 정상이었다고 기재되어 있는 점" -/
  f7 : w.looksSober = true

theorem holding (w : World) (hf : Findings w) : ¬ Refusal w := by
  have hs : ¬ Suspicion w := fun h => h.2 ⟨by simp [Std05, byVersion, OldPenalty, hf.f1, hf.f2, hf.f3], hf.f5, hf.f6, hf.f7⟩
  refine not_refusal_of_not_subject w ?_
  simp [RefusalSubject, Art109Era, byVersion, hf.f1, hf.f2, hf.f3, hs]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art107_2
    request := some .breathalyzer
    response := some .refused
    checkpoint := true
    sensorPositive := true
    looksSober := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2001Do5987
