import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2013-11-28 선고 2013도10436 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2013-11-28_2013도10436.md` (sha256 `e7fcd1fd0cd8f529…`).
문장 대장: `docs/dui44/ledger/2013도10436.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2013Do10436

namespace I1

/-!
## 쟁점 2013도10436-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s16] 원문: "이러한 원심판결에는 논리와 경험법칙을 위반하여 자유심증주의의 한계를 벗어나거나, 음주운전에 있어서 혈중알코올농도의 입증에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다고 할 것이다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "2011. 11. 11. 03:04경까지 약 6시간 가량 술을 마신 후 사고 신고가 된 04:00경까지 이 사건 차량을 운전한 사실" -/
  f1 : w.actDate = some 20111111
  /-- [s13] 원문: "사고 신고가 된 04:00경까지 이 사건 차량을 운전한 사실" -/
  f2 : w.operation = some .drove
  /-- [s13] 원문: "전신주가 부러져 이 사건 자동차 위로 넘어지게 하는" -/
  f3 : w.vehicle = some .automobile
  /-- [s13] 원문: "같은 날 04:56경 측정한 혈중알코올농도는 처벌기준치인 0.05%를 크게 상회하는 0.09%로 나타난 사실" -/
  f4 : w.bac = some (.later 90)
  /-- [s13] 원문: "2011. 11. 11. 03:04경까지 약 6시간 가량 술을 마신 후 사고 신고가 된 04:00경까지 이 사건 차량을 운전한 사실" -/
  f5 : w.sinceDrink = some 56

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "피고인은 이 사건 차량을 운전할 당시 적어도 혈중알코올농도 0.05% 이상의 술에 취한 상태에 있었다고 봄이 상당하다" -/
  a1 : w.bacEnough 50

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DrunkDriving w := by
  refine ⟨⟨Or.inl hf.f3, Or.inl hf.f2, Or.inl ?_⟩, ?_⟩
  · simp [OffRoadIncluded, byVersion, hf.f1]
  · exact Or.inl ⟨by simp [Std05, byVersion, hf.f1], _, hf.f4, fun h => absurd h.2.2.1 (by decide), Or.inr ⟨50, by decide, ha.a1⟩⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20111111
    operation := some .drove
    vehicle := some .automobile
    bac := some (.later 90)
    sinceDrink := some 56
    bacEnough := fun s => s = 50 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2013Do10436
