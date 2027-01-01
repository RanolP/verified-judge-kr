import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2017-06-15 선고 2017도5115 (특수공무집행방해·도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2017-06-15_2017도5115.md` (sha256 `c49096ade1eb00b9…`).
문장 대장: `docs/dui44/ledger/2017도5115.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2017Do5115

namespace I1

/-!
## 쟁점 2017도5115-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s24] 원문: "이러한 피고인의 행위는 도로교통법위반(음주측정거부)죄에 해당한다고 봄이 타당하다"

이 판결이 스스로 세운 법리로 증명함: sensor
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2016. 6. 11. 05:10경" -/
  f1 : w.actDate = some 20160611
  /-- [s19] 원문: "피고인 차량의 운전석 앞 유리창" -/
  f2 : w.vehicle = some .automobile
  /-- [s18] 원문: "차량을 10~15m 정도 2~3회에 걸쳐 조금씩 진행하다 멈추는 것을 반복하였고" -/
  f3 : w.operation = some .drove
  /-- [s18] 원문: "진로가 막히자 도로 우측에 정차하게 되었다" -/
  f4 : w.place = some .road
  /-- [s21] 원문: "공소외 1이 위 지구대에서 피고인에게 음주감지기에 의한 시험에 응할 것을 요구함" -/
  f5 : w.request = some .sensor
  /-- [s21] 원문: "위와 같은 요구에 전혀 응하지 않았고" -/
  f6 : w.response = some .refused
  /-- [s20] 원문: "피고인을 현행범으로 체포한 다음 인근의 ○○○지구대로 연행하였다" -/
  f7 : w.inCustody = true
  /-- [s19] 원문: "피고인에게서는 술 냄새가 나고 얼굴이 붉었고 보행상태도 다소 비틀거렸으며" -/
  f8 : w.looksSober = false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s24] 원문: "피고인에게는 당시 술에 취한 상태에서 자동차를 운전하였다고 인정할 만한 상당한 이유가 있었고" -/
  a1 : w.suspicion
  /-- [s24] 원문: "피고인은 음주측정기에 의한 측정 요구에도 응할 의사가 없음을 객관적으로 명백하게 표시하였다고 보기에 충분하고" -/
  a2 : w.refusalClear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Refusal w := by
  have hs : Suspicion w := ⟨ha.a1, fun h => by simp [SensorOnly, hf.f8] at h⟩
  refine ⟨⟨Or.inl hf.f2, Or.inl hf.f3, Or.inr (Or.inl hf.f4)⟩, Or.inr ⟨?_, hs⟩, Or.inr ⟨?_, hs⟩, Or.inr ⟨hf.f5, hf.f6, ha.a2⟩⟩
  · simp [SuspicionEra, byVersion, hf.f1]
  · simp [SuspicionGround, byVersion, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20160611
    vehicle := some .automobile
    operation := some .drove
    place := some .road
    request := some .sensor
    response := some .refused
    inCustody := true
    suspicion := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2017Do5115
