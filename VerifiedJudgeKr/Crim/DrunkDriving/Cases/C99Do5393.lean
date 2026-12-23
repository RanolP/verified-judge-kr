import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2001-06-26 선고 99도5393 (도로교통법위반)

원문: precedent-kr `형사/대법원/대법원_2001-06-26_99도5393.md` (sha256 `d4e6bf53665e9095…`).
문장 대장: `docs/dui44/ledger/99도5393.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C99Do5393

namespace I1

/-!
## 쟁점 99도5393-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s11] 원문: "이 사건 공소사실은 충분한 증명에 이르렀다고 볼 여지가 있다고 할 것이다"

**미증명** (court_undetermined): 대법원은 피고인에게 가장 유리한 분해량 0.008%로 계산하면 운전 당시 0.0836%가 되어 0.05% 이상이었음을 알 수 있다고 하면서도 공소사실이 "충분한 증명에 이르렀다고 볼 여지가 있다"(s11)고만 하고, 채증법칙 위반·법리오해를 이유로 무죄 판단을 파기환송했다. 운전 당시 농도는 환송 후 심리에 맡겨진 잠정적 판단이어서 인정사실(bac)로 두지 않았다(99도5541과 같은 처리). 운전 장소도 공소사실 소개 구절('평교다리 앞길')에만 있어 PlaceOk w가 나오지 않는다. 자동차등을 운전했다는 점과 행위일의 기준이 0.05%라는 점만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s6] 원문: "피고인은 1999. 5. 27. 16:00경부터 17:00경까지 공소외인과 막걸리 2병(1병의 용량 750㎖, 알콜올농도 6%)을 마셨는데 피고인은 그 중 1병(750㎖) 정도를 마신 사실, ② 피고인은 같은 날 19:00경 작업을 마치고 한숨 잔 후 같은 날 22:40경 위 차량을 운전하다가 이 사건 교통사고를 일으킨 사실" -/
  f1 : w.actDate = some 19990527
  /-- [m1] 원문: "구 도로교통법(2001. 1. 26. 법률 제6392호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 6392
  /-- [m1] 원문: "제107조의2 제1호" -/
  f3 : w.penalty = some .art107_2
  /-- [s11] 원문: "피고인이 위 화물차를 운전할 당시" -/
  f4 : w.vehicle = some .automobile
  /-- [s11] 원문: "피고인이 위 화물차를 운전할 당시" -/
  f5 : w.operation = some .drove

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : CoveredVehicle w ∧ Driving w ∧ Std05 w := by
  exact ⟨Or.inl hf.f4, Or.inl hf.f5, by simp [Std05, byVersion, hf.f1]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 19990527
    lawBefore := some 6392
    penalty := some .art107_2
    vehicle := some .automobile
    operation := some .drove }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C99Do5393
