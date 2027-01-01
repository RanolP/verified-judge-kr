import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2013-11-28 선고 2013도8649 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2013-11-28_2013도8649.md` (sha256 `175df9975c20d8e2…`).
문장 대장: `docs/dui44/ledger/2013도8649.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2013Do8649

namespace I1

/-!
## 쟁점 2013도8649-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s14] 원문: "이러한 원심판결에는 논리와 경험법칙을 위반하여 자유심증주의의 한계를 벗어나거나, 음주운전에 있어서 혈중알코올농도의 입증에 관한 법리를 오해하여 판결에 영향을 미친 위법이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "2012. 12. 14. 01:00경까지 상당한 양의 술을 마신 후 잠을 잤고 같은 날 아침 10:00경부터 11:30경까지 소주 1병을 마신 후 같은 날 11:45경부터 11:55경까지 이 사건 승합차량을 운전한 사실" -/
  f1 : w.actDate = some 20121214
  /-- [s11] 원문: "같은 날 11:45경부터 11:55경까지 이 사건 승합차량을 운전한 사실" -/
  f2 : w.operation = some .drove
  /-- [s11] 원문: "이 사건 승합차량을 운전한 사실" -/
  f3 : w.vehicle = some .automobile
  /-- [s11] 원문: "피고인이 도로를 역주행하다 정상적으로 운행하던 버스 옆을 충격하는 사고를 일으키게 되어" -/
  f4 : w.place = some .road
  /-- [s11] 원문: "같은 날 12:54경 측정한 혈중알코올농도는 가중처벌기준치인 0.2%를 크게 상회하는 0.255%로 나타난 사실" -/
  f5 : w.bac = some (.later 255)

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "피고인은 이 사건 승합차량을 운전할 당시 적어도 혈중알코올농도 0.2% 이상의 술에 취한 상태에 있었다고 봄이 상당하다" -/
  a1 : w.bacEnough 200

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : DrunkDriving w ∧ Tier w 200 := by
  have hb : ∀ t, t ≤ 200 → BacAtLeast w t := fun t ht =>
    ⟨_, hf.f5, fun h => absurd h.2.2.1 (by omega), Or.inr ⟨200, ht, ha.a1⟩⟩
  refine ⟨⟨⟨Or.inl hf.f3, Or.inl hf.f2, Or.inr (Or.inl hf.f4)⟩, Or.inl ⟨?_, hb 50 (by decide)⟩⟩, ?_, ?_, hb 200 (by decide)⟩
  · simp [Std05, byVersion, hf.f1]
  · exact Or.inl ⟨rfl, by simp [Since2011, byVersion, hf.f1]⟩
  · simp [hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20121214
    operation := some .drove
    vehicle := some .automobile
    place := some .road
    bac := some (.later 255)
    bacEnough := fun s => s = 200 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2013Do8649
