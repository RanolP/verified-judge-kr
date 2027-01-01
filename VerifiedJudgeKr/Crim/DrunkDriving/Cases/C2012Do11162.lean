import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2012-12-13 선고 2012도11162 (공용물건손상·도로교통법위반(무면허운전)·공무집행방해·상해·도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2012-12-13_2012도11162.md` (sha256 `4ae00751b06581b5…`).
문장 대장: `docs/dui44/ledger/2012도11162.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2012Do11162

namespace I1

/-!
## 쟁점 2012도11162-1 — 보정용

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s20] 원문: "그에 불응하였다고 하여 피고인을 음주측정거부에 관한 도로교통법 위반죄로 처벌할 수는 없으며"

이 판결이 스스로 세운 법리로 증명함: unlawful_arrest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로교통법(2011. 6. 8. 법률 제10790호로 개정되기 전의 것) 제44조 제2항" -/
  f1 : w.lawBefore = some 10790
  /-- [s18] 원문: "피고인은 화물차를 운전하여 가다가 음주단속을 당하게 되자" -/
  f2 : w.vehicle = some .automobile
  /-- [s18] 원문: "피고인은 화물차를 운전하여 가다가 음주단속을 당하게 되자" -/
  f3 : w.operation = some .drove
  /-- [s18] 원문: "피고인을 제압한 이후에는 가족인 피고인의 처에게 피고인을 인계하였어야 하는데도, 피고인의 처에게 봉담지구대로 데려간다고 말한 다음 피고인 처의 의사에 반하여 그대로 봉담지구대로 데려간 점" -/
  f4 : w.inCustody = true
  /-- [s25] 원문: "음주측정기에 입김을 불어넣는 방법으로 음주측정에 응할 것을 요구받았으나 1차 측정을 거부한 사실" -/
  f5 : w.request = some .breathalyzer ∧ w.response = some .refused

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "경찰관 공소외 1 등이 피고인을 봉담지구대로 데려간 행위는 위법한 체포에 해당한다고 보아야 한다" -/
  a1 : ¬ w.custodyLawful

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalExcepted w := by
  exact Or.inl ⟨hf.f4, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10790
    vehicle := some .automobile
    operation := some .drove
    inCustody := true
    request := some .breathalyzer
    response := some .refused
    custodyLawful := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2012Do11162
