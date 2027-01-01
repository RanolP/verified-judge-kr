import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2006-11-23 선고 2005도6368 (도로교통법위반(음주운전)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2006-11-23_2005도6368.md` (sha256 `2130d8bc8c94e427…`).
문장 대장: `docs/dui44/ledger/2005도6368.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2005Do6368

namespace I1

/-!
## 쟁점 2005도6368-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s16] 원문: "도로교통법위반(음주운전)의 점에 대하여 무죄로 판단하였는바, 앞서 본 법리에 비추어 보건대 이러한 원심의 인정과 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: late_gap
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545
  /-- [m3] 원문: "제107조의2 제1호" -/
  f3 : w.penalty = some .art107_2
  /-- [s16] 원문: "피고인이 이 사건 화물차를 운전한 시각은" -/
  f4 : w.vehicle = some .automobile
  /-- [s16] 원문: "피고인이 이 사건 화물차를 운전한 시각은" -/
  f5 : w.operation = some .drove
  /-- [s13] 원문: "이 사건과 같이 0.05%를 약간 넘는 0.052%로 산정되었다고 하여" -/
  f6 : ∃ b, w.bac = some (.withOther (.later 52) b)
  /-- [s13] 원문: "음주운전 시각(기록상 음주시점은 그로부터 80분 전인 23:30경이다)" -/
  f7 : w.sinceDrink = some 80
  /-- [s16] 원문: "11은 음주수치가 최고농도에 이른 01:00경부터 혈액채취시간인 01:11경까지의 시간임, 소수점 넷째 자리 미만 버림}로 추산되나, 피고인이 이 사건 화물차를 운전한 시각은 그로부터 10분 정도 이전이고" -/
  f8 : w.sinceDrive = some 21

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "호홉측정기에 의한 혈중 알코올농도 측정치가 0.05%를 훨씬 상회하는 0.065%로 측정되었다 하여 달리 볼 것은 아니다" -/
  a1 : ¬ w.otherOk

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  obtain ⟨b, hb⟩ := hf.f6
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f1, hf.f2]) ?_
  exact not_bacAtLeast_of_both w 50 b _ hb
    (fun p => p.1 ⟨⟨80, hf.f7, by decide⟩, ⟨21, hf.f8, by decide⟩, by decide, by decide⟩) (fun p => ha.a1 p.2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove
    bac := some (.withOther (.later 52) 65)
    sinceDrink := some 80
    sinceDrive := some 21 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2005Do6368
