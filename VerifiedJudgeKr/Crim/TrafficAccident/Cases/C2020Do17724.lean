import VerifiedJudgeKr.Crim.TrafficAccident.Rules

/-!
# 대법원 2022-04-14 선고 2020도17724 (교통사고처리특례법위반(치상))

원문: precedent-kr `형사/대법원/대법원_2022-04-14_2020도17724.md` (sha256 `a866509d98ec9106…`).
문장 대장: `docs/traffic3/ledger/2020도17724.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.TrafficAccident.Cases.C2020Do17724

namespace I1

/-!
## 쟁점 2020도17724-1 — 검증용(사후 검증)

법원의 결론: 공소를 제기할 수 있다(특례가 적용되지 않는다)
[s13] 원문: "「교통사고처리 특례법」 제3조 제2항 단서 제6호에 해당한다고 봄이 타당하고"

이 판결이 스스로 세운 법리로 증명함: yield_duty
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (11개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "화물차 적재함 부분과 충돌하여 상해를 입었다는 것이다" -/
  f1 : w.charge = .injury
  /-- [s10] 원문: "피고인이 2020. 2. 4. 18:50 화물차를 운전하여" -/
  f2 : w.accidentDate = some 20200204
  /-- [s13] 원문: "「교통사고처리 특례법」 제3조 제2항 단서 제6호에 해당한다고 봄이 타당하고" -/
  f3 : w.raised = some [.clause .crosswalk]
  /-- [s11] 원문: "피고인이 피해자보다 먼저 화물차를 운전하여" -/
  f4 : w.accusedDrove = true
  /-- [s11] 원문: "횡단보도 앞에서 일시정지하지 않은 채 그대로 진행한 사실" -/
  f5 : w.whileDriving = true
  /-- [s11] 원문: "피해자(14세)가 횡단보도를 뛰어 건너다가" -/
  f6 : w.pedOnCrosswalk = true
  /-- [s11] 원문: "횡단보도를 뛰어 건너다가" -/
  f7 : w.pedMode = .walking
  /-- [s11] 원문: "횡단보행자용 신호기가 없는 횡단보도" -/
  f8 : w.pedLight = .noSignal
  /-- [s11] 원문: "피해자(14세)" -/
  f9 : w.victimAge = some 14
  /-- [s11] 원문: "피고인이 피해자보다 먼저 화물차를 운전하여 횡단보행자용 신호기가 없는 횡단보도에 진입하면서 횡단보도 앞에서 일시정지하지 않은 채 그대로 진행한 사실" -/
  f10 : w.passedWithoutStop = true
  /-- [s11] 원문: "횡단보도를 뛰어 건너다가 피고인의 화물차 오른쪽 적재함 부분과 충돌한 사실" -/
  f11 : w.struckPed = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "피고인의 위와 같은 의무 위반이 이 사건 교통사고 발생의 원인이 되었다고 보아야 한다" -/
  a2 : w.directCause .crosswalk

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Excluded3 w := by
  exact excluded3_of_clause w .crosswalk ⟨hf.f1, ⟨⟨hf.f6, by simp [hf.f8], by simp [hf.f7]⟩, Or.inr ⟨hf.f10, hf.f11⟩⟩, ha.a2⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    accidentDate := some 20200204
    raised := some [.clause .crosswalk]
    pedOnCrosswalk := true
    victimAge := some 14
    passedWithoutStop := true
    struckPed := true
    directCause := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.TrafficAccident.Cases.C2020Do17724
