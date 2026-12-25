import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2000-11-10 선고 99도5541 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2000-11-10_99도5541.md` (sha256 `ff40883d535e9aed…`).
문장 대장: `docs/dui44/ledger/99도5541.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C99Do5541

namespace I1

/-!
## 쟁점 99도5541-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s19] 원문: "위 공소사실이 범죄의 증명이 없는 경우에 해당한다고 직권으로 판단한 것은 심리를 다하지 아니하여 사실을 오인하였거나 도로교통법 제41조 소정의 술에 취한 상태에 관한 법리를 오해함으로써 판결 결과에 영향을 미친 위법이 있다"

**미증명** (court_undetermined): 대법원은 위드마크 계산 결과 운전 당시 0.05%를 상당히 초과한다고 하면서도 공소사실이 "충분한 증명에 이르렀다고 볼 여지가 있다"고만 하고, 심리 미진·법리 오해를 이유로 무죄 판단을 파기환송했다. 또 행위일(1999. 6. 27.)과 운전 장소(앞길)는 공소사실의 요지(s8, 당사자 주장)에만 있고 법원이 인정한 사실 문장에는 없다. 적용 벌칙 조문이나 구법 표기도 없어 Std05 w(0.05% 기준 시기)와 PlaceOk w를 끌어낼 수 없다. 운전 당시 농도(bac)도 환송 후 심리에 맡겨진 잠정적 판단이어서 인정사실로 두지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "술을 먹고 오토바이를 운전한 사실이 밝혀지자" -/
  f1 : w.vehicle = some .automobile ∨ w.vehicle = some .moped
  /-- [s11] 원문: "술을 먹고 오토바이를 운전한 사실이 밝혀지자" -/
  f2 : w.operation = some .drove

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CoveredVehicle w ∧ Driving w := by
  refine ⟨?_, Or.inl hf.f2⟩
  rcases hf.f1 with h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    vehicle := some .moped
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C99Do5541
