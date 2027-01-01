import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2001-08-21 선고 2001도2823 (특정범죄가중처벌등에관한법률위반(도주차량)·도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2001-08-21_2001도2823.md` (sha256 `40ed1fc8b3a322c5…`).
문장 대장: `docs/dui44/ledger/2001도2823.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2001Do2823

namespace I1

/-!
## 쟁점 2001도2823-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s47] 원문: "위의 계산 결과로써 피고인의 음주운전사실을 인정할 수 있다 할 것이다"

**미증명** (no_facts): 2000년의 행위라 음주운전이 되려면 도로에서 운전한 사실이 있어야 하는데, 법원이 그렇게 인정한 문장이 없다. s30 "위 진행차선의 도로 중앙부위에"는 사고(특가법 부분)를 따지는 가정문이다. s9 "노상을 … 진행함에 있어"는 제1심 인정을 옮긴 것이고 대법원이 그 역과 경로를 배척하고 원심을 파기했다. s33 "도로를 따라 걸어가"는 증인들이 걸은 길에 관한 진술이다. 운전한 사실, 차종, 운전 당시 농도는 그대로 인정되어 부분 증명으로 남긴다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s44] 원문: "피고인이 2000. 7. 19. 03:20경 혈중 알코올농도 0.09%의 주취상태에서 이 사건 차량을 운전하였다는 이 부분 공소사실" -/
  f1 : w.actDate = some 20000719
  /-- [s9] 원문: "프린스 승용차를 운전하여" -/
  f2 : w.vehicle = some .automobile
  /-- [s32] 원문: "피고인이 운전한 이 사건 사고차량에 탑승하여 안보수련원과 수련식당을 왕복한" -/
  f3 : w.operation = some .drove
  /-- [s47] 원문: "03:20 당시의 혈중 알코올농도를 계산하면 도로교통법상 처벌의 기준이 넘는 0.0636%{=0.012%＋0.008%×(6＋37/60)}가 됨은 계산상 분명하고" -/
  f5 : ∃ b, w.bac = some (.found b) ∧ 63 ≤ b

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CoveredVehicle w ∧ Driving w ∧ OverLimit w := by
  obtain ⟨b, hb, h⟩ := hf.f5
  refine ⟨Or.inl hf.f2, Or.inl hf.f3, overLimit_of_std05 w b ?_ hb (by omega)⟩
  simp [Std05, byVersion, hf.f1]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20000719
    vehicle := some .automobile
    operation := some .drove
    bac := some (.found 63) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2001Do2823
