import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2012-02-09 선고 2011도4328 (공무집행방해·도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2012-02-09_2011도4328.md` (sha256 `b3fda28957614943…`).
문장 대장: `docs/dui44/ledger/2011도4328.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2011Do4328

namespace I1

/-!
## 쟁점 2011도4328-1 — 보정용

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s10] 원문: "그러한 음주측정 요구에 불응한 피고인의 행위는, 피고인에 대한 보호조치가 경찰관직무집행법을 위반한 것으로서 위법함에도 불구하고 그러한 위법한 보호조치 상태를 이용하여 음주측정 요구가 이루어졌다는 등의 특별한 사정이 없는 한, 음주측정불응죄에 해당한다고 보아야 한다"

**미증명** (no_facts): 법원은 보호조치된 피고인에 대한 측정 요구가 구 도로교통법 제44조 제2항에 따른 것이고 불응은 특별한 사정이 없는 한 음주측정불응죄에 해당한다고 하면서, 보호조치의 종료 여부를 더 심리하라고 파기환송했다. 판결문에는 피고인이 차를 운전했다는 인정 구절이 없고(도로에 시동을 켠 채 정차해 있었다는 사실뿐이다), 술에 취한 상태에 있다고 인정할 만한 상당한 이유가 있다는 법원의 판단 구절도 없으며(경찰관이 술에 취한 것으로 보았다는 사실뿐이다), 요구한 측정의 방법(호흡측정기인지)도 적혀 있지 않다. 그래서 Driver w, RefusalSubject w, NotComplied w가 증명되지 않는다. 차의 종류도 "자신의 차량"이라고만 적혀 있어 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "2009. 11. 3. 00:47부터 같은 날 01:09까지 피고인에게 3회에 걸쳐 음주측정을 요구하였으나" -/
  f1 : w.actDate = some 20091103
  /-- [m1] 원문: "구 도로교통법(2011. 6. 8. 법률 제10790호로 개정되기 전의 것) 제44조 제2항" -/
  f2 : w.lawBefore = some 10790
  /-- [m1] 원문: "제148조의2 제2호" -/
  f3 : w.penalty = some .art148_2
  /-- [s9] 원문: "맥도널드 앞 도로의 편도 2차로 중 1차로에서 자신의 차량에 시동을 켠 채로 그대로 정차하여" -/
  f4 : w.place = some .road
  /-- [s9] 원문: "피고인에게 3회에 걸쳐 음주측정을 요구하였으나 피고인은 이에 불응한 사실" -/
  f5 : w.response = some .refused
  /-- [s9] 원문: "순찰차 뒷자리에 태운 뒤 일산경찰서 탄현지구대로 데려왔으며, 경찰관들은 피고인이 지구대에 도착한 직후인" -/
  f6 : w.inCustody = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "경찰관이 탄현지구대로 보호조치된 피고인에게 음주측정을 요구한 것은 구 도로교통법 제44조 제2항에 따른 것이라고 할 것이므로" -/
  a1 : RequestGround w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actDate := some 20091103
    lawBefore := some 10790
    penalty := some .art148_2
    place := some .road
    response := some .refused
    inCustody := true
    safetyNeed := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, RequestGround]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2011Do4328
