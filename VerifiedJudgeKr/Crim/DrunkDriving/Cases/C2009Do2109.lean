import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2011-04-28 선고 2009도2109 (도로교통법위반(음주운전)·도로교통법위반(무면허운전))

원문: precedent-kr `형사/대법원/대법원_2011-04-28_2009도2109.md` (sha256 `e8867ac943b3523b…`).
문장 대장: `docs/dui44/ledger/2009도2109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2009Do2109

namespace I1

/-!
## 쟁점 2009도2109-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s13] 원문: "이 사건 공소사실 중 음주운전의 점에 대하여는 범죄의 증명이 없다는 이유로 무죄를 선고한 원심판결은 정당하고"

**미증명** (rule_gap): 법원은 영장 없이 채혈한 혈액의 감정서와 주취운전자적발보고서가 위법수집증거로서 증거능력이 없고 달리 증거가 없어 범죄의 증명이 없다고 했다. 증거능력 판단을 구성요건으로 잇는 규칙이 없다. 판결문에는 어느 요건(혈중알코올농도)이 인정되지 않는지 말하는 구절이 없어 ¬ OverLimit w를 판단 전제로 받지 않았다(받으면 결론 문장 '범죄의 증명이 없다'를 되풀이하게 된다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "피고인이 2008. 6. 25. 21:00경 판시 장소에서 화물자동차를 운전하여 가다가" -/
  f1 : w.actDate = some 20080625
  /-- [s11] 원문: "화물자동차를 운전하여 가다가" -/
  f2 : w.vehicle = some .automobile
  /-- [s11] 원문: "화물자동차를 운전하여 가다가" -/
  f3 : w.operation = some .drove
  /-- [s11] 원문: "화물자동차를 운전하여 가다가 도로 우측 가드레일을 들이받고" -/
  f4 : w.place = some .road
  /-- [m1] 원문: "구 도로교통법(2009. 4. 1. 법률 제9580호로 개정되기 전의 것) 제150조 제1호" -/
  f5 : w.penalty = some .art150

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20080625
    vehicle := some .automobile
    operation := some .drove
    place := some .road
    penalty := some .art150 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2009Do2109
