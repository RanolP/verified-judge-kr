import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2016-09-28 선고 2015도2798 (도로교통법위반(음주운전))

원문: precedent-kr `형사/대법원/대법원_2016-09-28_2015도2798.md` (sha256 `a7262e2d84e49c08…`).
문장 대장: `docs/dui44/ledger/2015도2798.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2015Do2798

namespace I1

/-!
## 쟁점 2015도2798-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립한다(유죄 판단을 수긍하거나 무죄 판단을 파기)
[s13] 원문: "원심의 위와 같은 판단에 피고인의 상고이유 주장과 같이 피고인이 아닌 자의 공판기일에서의 진술이 피고인 또는 피고인 아닌 타인의 진술을 내용으로 한 때의 증거능력에 관한 법리를 오해한 잘못이 없다"

**미증명** (no_facts): 판결문은 임의동행의 적법성과 전문진술의 증거능력만 판단했다. 운전 사실은 '공소사실 기재와 같이 음주운전을 하였다'는 원심 판단을 옮긴 것뿐이고, 행위일, 차의 종류, 운전 장소, 운전 당시 혈중알코올농도를 말하는 문장이 없어 Driver w와 OverLimit w의 전제가 없다. 증거능력을 가르는 규칙도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [m1] 원문: "제148조의2 제2항 제2호" -/
  f3 : w.penalty = some .art148_2
  /-- [s9] 원문: "피고인이 경찰관으로부터 음주측정을 위해 경찰서에 동행할 것을 요구받고 자발적인 의사에 의해 순찰차에 탑승하였고" -/
  f4 : w.inCustody = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "피고인에 대한 임의동행은 피고인의 자발적인 의사에 의하여 이루어졌고" -/
  a1 : w.custodyLawful

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    penalty := some .art148_2
    inCustody := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C2015Do2798
