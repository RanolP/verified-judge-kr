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

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s7] 원문: "2005. 8. 29. 21:00경부터 같은 날 22:30경까지 대전 유성구 궁동에 있는 상호불상의 호프집에서 소주 4~5잔을 마신 후 자신의 승용차를 운전하여 집으로 귀가하다가 음주단속에 적발되어 같은 날 23:26경" -/
  f1 : w.actDate = some 20050829
  /-- [m1] 원문: "구 도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545
  /-- [s7] 원문: "자신의 승용차를 운전하여 집으로 귀가하다가" -/
  f3 : w.vehicle = some .automobile
  /-- [s7] 원문: "자신의 승용차를 운전하여 집으로 귀가하다가" -/
  f4 : w.operation = some .drove
  /-- [s9] 원문: "위드마크 공식에 의한 혈중알코올농도가 겨우 0.05%에 불과한 점" -/
  f5 : ∃ b, w.bac = some (.withOther (.later 50) b)
  /-- [s7] 원문: "같은 날 22:30경까지 대전 유성구 궁동에 있는 상호불상의 호프집에서 소주 4~5잔을 마신 후 자신의 승용차를 운전하여 집으로 귀가하다가 음주단속에 적발되어 같은 날 23:26경" -/
  f6 : w.sinceDrink = some 56
  /-- [s7] 원문: "같은 날 23:26경 호흡식 음주측정기에 의하여 혈중알코올농도를 측정한 결과 그 수치가 0.053%로 나왔고, 이에 피고인이 혈액채취에 의한 혈중알코올농도측정을 요구하여 같은 날 23:57경 대전 소재 성심병원에서 혈액을 채취하여" -/
  f7 : w.sinceDrive = some 31

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "처벌기준치를 겨우 0.003% 넘는 0.053%의 호흡측정결과 수치만으로는 합리적 의심을 넘는 충분한 정도로 음주운전의 입증이 있다고 볼 수는 없다" -/
  a1 : ¬ w.otherOk

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  obtain ⟨b, hb⟩ := hf.f5
  refine not_drunk_of_std05 w (by simp [Std03, byVersion, hf.f1]) ?_
  exact not_bacAtLeast_of_both w 50 b _ hb
    (fun p => p.1 ⟨⟨56, hf.f6, by decide⟩, ⟨31, hf.f7, by decide⟩, by decide, by decide⟩) (fun p => ha.a1 p.2)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20050829
    lawBefore := some 7545
    vehicle := some .automobile
    operation := some .drove
    bac := some (.withOther (.later 50) 53)
    sinceDrink := some 56
    sinceDrive := some 31 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2006Do5683
