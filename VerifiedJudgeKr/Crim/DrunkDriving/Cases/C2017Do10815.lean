import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2021-01-14 선고 2017도10815 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2021-01-14_2017도10815.md` (sha256 `73b81ab11f1198f7…`).
원심: 창원지방법원 2017-06-22 선고 2017노508, precedent-kr `형사/하급심/창원지방법원_2017-06-22_2017노508.md` (sha256 `4df458c2e301991b…`).
문장 대장: `docs/dui44/ledger/2017도10815.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2017Do10815

namespace I1

/-!
## 쟁점 2017도10815-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s10] 원문: "원심의 판단에 도로교통법상의 ‘운전’에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: launch
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [원심 창원지방법원 2017-06-22 선고 2017노508 · a19] 원문: "2016. 1. 29. 03:50경 사고장소에서"
  상급심에서 파기·배척되지 않음: 상고이유는 운전의 법리뿐이고(s10), 대법원은 이 사실을 바탕으로 한 무죄 판단을 수긍해 상고를 기각했다(s5, s10). 제1심 인정사실을 원심이 그대로 받아들였다(a25, a26). -/
  f1 : w.actDate = some 20160129
  /-- [m1] 원문: "구 도로교통법(2017. 3. 21. 법률 제14617호로 개정되기 전의 것)" -/
  f2 : w.lawBefore = some 14617
  /-- [원심 창원지방법원 2017-06-22 선고 2017노508 · a25] 원문: "피고인은 이 사건 승용차를 운전할 고의로 시동을 걸고 기어를 조작하고 액셀을 밟기는 하였으나"
  상급심에서 파기·배척되지 않음: 상고이유는 운전의 법리뿐이고(s10), 대법원은 이 사실을 바탕으로 한 무죄 판단을 수긍해 상고를 기각했다(s5, s10). -/
  f3 : w.operation = some .launched
  /-- [원심 창원지방법원 2017-06-22 선고 2017노508 · a25] 원문: "사고로 인하여 이 사건 승용차가 전혀 움직일 수 없는 상태에 있어"
  상급심에서 파기·배척되지 않음: 상고이유는 운전의 법리뿐이고(s10), 대법원은 이 사실을 바탕으로 한 무죄 판단을 수긍해 상고를 기각했다(s5, s10). -/
  f4 : w.unableToLaunch = true

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  apply not_drunk_of_not_driving
  simp [Driving, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20160129
    lawBefore := some 14617
    operation := some .launched
    unableToLaunch := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2017Do10815
