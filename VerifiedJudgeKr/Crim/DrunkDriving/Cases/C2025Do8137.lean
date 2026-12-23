import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2025-12-11 선고 2025도8137 (교통사고처리특례법위반(치상)·도로교통법위반(음주운전)[혈중알코올농도가 처벌기준치를 초과하는지 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2025-12-11_2025도8137.md` (sha256 `d8728645357df98c…`).
문장 대장: `docs/dui44/ledger/2025도8137.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2025Do8137

namespace I1

/-!
## 쟁점 2025도8137-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s25] 원문: "이러한 원심판단에는 음주운전에서의 혈중알코올농도 증명 등에 관한 법리를 오해하거나 필요한 심리를 다하지 아니한 채 논리와 경험 법칙을 위반하여 자유심증주의 한계를 벗어나 판결에 영향을 미친 잘못이 있다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "피고인은 2023. 10. 9. 18:10경까지 술을 마셨고, 이후 약 30m가량 자동차를 운전하다가 같은 날 18:18경 이 사건 교통사고를 일으켰으며" -/
  f1 : w.actDate = some 20231009
  /-- [s15] 원문: "약 30m가량 자동차를 운전하다가" -/
  f2 : w.vehicle = some .automobile
  /-- [s15] 원문: "약 30m가량 자동차를 운전하다가" -/
  f3 : w.operation = some .drove
  /-- [s20] 원문: "이 사건 승용차를 운전하여 2차로에서 1차로로 차로를 변경하던 중" -/
  f4 : w.place = some .road
  /-- [s23] 원문: "운전 당시 혈중알코올농도 수치가 0.03% 이상이었다고 보는 것이 논리와 경험칙에 부합한다" -/
  f5 : ∃ b, w.bac = some b ∧ 30 ≤ b

theorem holding (w : World) (hf : Findings w) : DrunkDriving w := by
  refine ⟨⟨Or.inl hf.f2, Or.inl hf.f3, Or.inl ?_⟩, ?_⟩
  · simp [OffRoadIncluded, byVersion, hf.f1]
  · obtain ⟨b, hb, h⟩ := hf.f5
    exact overLimit_of_std03 w b (by simp [Std03, byVersion, hf.f1]) hb h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20231009
    vehicle := some .automobile
    operation := some .drove
    place := some .road
    bac := some 37 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2025Do8137
