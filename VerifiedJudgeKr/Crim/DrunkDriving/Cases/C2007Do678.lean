import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2007-03-30 선고 2007도678 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2007-03-30_2007도678.md` (sha256 `d1e2dbd760d22b40…`).
문장 대장: `docs/dui44/ledger/2007도678.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2007Do678

namespace I1

/-!
## 쟁점 2007도678-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s12] 원문: "주취운전에 해당하는 것으로 본 조치는 옳고"

이 판결이 스스로 세운 법리로 증명함: partly_on_road
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [m1] 원문: "구 도로교통법(2005. 5. 31. 법률 제7545호로 전문 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 7545
  /-- [s12] 원문: "피고인이 0.134%의 주취상태로" -/
  f3 : w.bac = some (.found 134)
  /-- [s12] 원문: "판시 승용차를 운전하여 주차장을 빠져나와" -/
  f4 : w.vehicle = some .automobile
  /-- [s12] 원문: "판시 승용차를 운전하여 주차장을 빠져나와" -/
  f5 : w.operation = some .drove
  /-- [s12] 원문: "그 주차장 입구와 연결된 횡단보도에 위 승용차의 앞 부분이 30cm가량 걸치도록 진입한" -/
  f6 : w.place = some .partlyOnRoad

theorem holding (w : World) (hf : Findings w) : DrunkDriving w := by
  refine ⟨⟨Or.inl hf.f4, Or.inl hf.f5, Or.inr (Or.inr (Or.inl hf.f6))⟩, ?_⟩
  refine overLimit_of_std05 w 134 ?_ hf.f3 (by decide)
  simp [Std05, byVersion, hf.f1, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7545
    vehicle := some .automobile
    operation := some .drove
    place := some .partlyOnRoad
    bac := some (.found 134) }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2007Do678
