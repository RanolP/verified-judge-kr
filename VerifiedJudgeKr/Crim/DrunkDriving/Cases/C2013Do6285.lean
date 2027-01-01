import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2013-10-24 선고 2013도6285 (도로교통법 위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2013-10-24_2013도6285.md` (sha256 `7429ae18f8aaeab9…`).
문장 대장: `docs/dui44/ledger/2013도6285.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2013Do6285

namespace I1

/-!
## 쟁점 2013도6285-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s15] 원문: "이 부분 공소사실을 무죄로 판단한 결론은 정당하고"

이 판결이 스스로 세운 법리로 증명함: later_reading, slight_excess_other
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고인은 2012. 7. 8. 01:45경까지 ‘○○국수’에서 안주와 함께 소주 4잔 정도를 마신 사실, ② 이후 피고인은 운전을 시작하여 02:08경까지 운전을 하였고" -/
  f1 : w.actDate = some 20120708
  /-- [s11] 원문: "이후 피고인은 운전을 시작하여 02:08경까지 운전을 하였고" -/
  f2 : w.operation = some .drove
  /-- [s11] 원문: "경찰로부터 호흡측정을 받았는데, 그 혈중알코올농도는 0.080%로 측정된 사실, ③ 이에 피고인이 채혈측정을 요구하여 02:43경 서울성북성심의원에서 채혈이 이루어졌으며, 감정의뢰를 받은 국립과학수사연구원의 감정결과에 의한 혈중알코올농도는 0.201%로 측정된 사실" -/
  f3 : w.bac = some (.withOther (.later 201) 80)
  /-- [s11] 원문: "피고인은 2012. 7. 8. 01:45경까지 ‘○○국수’에서 안주와 함께 소주 4잔 정도를 마신 사실, ② 이후 피고인은 운전을 시작하여 02:08경까지 운전을 하였고" -/
  f4 : w.sinceDrink = some 23
  /-- [s14] 원문: "운전을 종료한 때로부터 35분이 경과한 시점에서 측정된" -/
  f5 : w.sinceDrive = some 35

theorem holding (w : World) (hf : Findings w) : ¬ Tier w 200 := by
  exact fun h => not_bacAtLeast_of_both w 200 80 (.later 201) hf.f3
    (fun p => p.1 ⟨⟨23, hf.f4, by decide⟩, ⟨35, hf.f5, by decide⟩, by decide, by decide⟩) (fun p => absurd p.1 (by decide)) h.2.2

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20120708
    operation := some .drove
    bac := some (.withOther (.later 201) 80)
    sinceDrink := some 23
    sinceDrive := some 35 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013도6285-2 — 보정용

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s28] 원문: "운전 종료 당시 피고인의 혈중알코올농도가 0.05% 이상이었다고 보기 어렵다고 한 원심의 위와 같은 판단에는 음주운전에 있어서 혈중알코올농도의 입증에 관한 법리를 오해하여 필요한 심리를 다하지 못하였거나 논리와 경험칙을 위반하여 자유심증주의의 한계를 벗어난 위법이 있다고 할 것이다"

**미증명** (court_undetermined): 대법원은 운전 당시 0.05% 이상이었다고 인정하지 않고 "적어도 0.05% 이상이었을 가능성은 충분해 보인다"(s25)고만 한 뒤, 심리 미진·경험칙 위반을 이유로 무죄 판단을 파기환송했다. 법원이 인정한 운전 당시 농도가 없어 OverLimit w가 나오지 않는다. 호흡측정치 0.080%·혈액측정치 0.201%는 운전 뒤의 측정치여서 bac로 옮기지 않았다. 차의 종류를 말하는 구절도 없다(CoveredVehicle w).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고인은 2012. 7. 8. 01:45경까지 ‘○○국수’에서 안주와 함께 소주 4잔 정도를 마신 사실, ② 이후 피고인은 운전을 시작하여 02:08경까지 운전을 하였고" -/
  f1 : w.actDate = some 20120708
  /-- [s11] 원문: "이후 피고인은 운전을 시작하여 02:08경까지 운전을 하였고" -/
  f2 : w.operation = some .drove

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Driving w ∧ PlaceOk w := by
  refine ⟨Or.inl hf.f2, Or.inl ?_⟩
  simp [OffRoadIncluded, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20120708
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DrunkDriving.Cases.C2013Do6285
