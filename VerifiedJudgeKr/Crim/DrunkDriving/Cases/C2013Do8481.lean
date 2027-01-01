import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 2015-12-24 선고 2013도8481 (도로교통법위반(음주측정거부))

원문: precedent-kr `형사/대법원/대법원_2015-12-24_2013도8481.md` (sha256 `f2cc3cdce36d551c…`).
문장 대장: `docs/dui44/ledger/2013도8481.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C2013Do8481

namespace I1

/-!
## 쟁점 2013도8481-1 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s13] 원문: "피고인이 그와 같은 음주측정요구에 불응하였다고 하여 음주측정불응죄로 처벌할 수는 없다"

이 판결이 스스로 세운 법리로 증명함: unlawful_arrest
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "피고인은 교통조사계 사무실에서 같은 날 09:06경, 09:21경, 09:33경 등 3회에 걸쳐 음주측정요구를 받았으나 이를 모두 거부한 사실" -/
  f1 : w.response = some .refused
  /-- [s12] 원문: "위 경찰관들은 피고인의 팔을 잡아당기며 교통조사계 사무실로 이끌었고, 피고인은 교통조사계 사무실에서 같은 날 09:06경, 09:21경, 09:33경 등 3회에 걸쳐 음주측정요구를 받았으나" -/
  f2 : w.inCustody = true
  /-- [s12] 원문: "2012. 5. 29. 05:21경 폭행 신고를 받고" -/
  f3 : w.actDate = some 20120529

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "동행하기를 거절하는 피고인의 팔을 잡아끌고 교통조사계로 데리고 간 것은 위법한 강제연행에 해당하므로" -/
  a1 : ¬ w.custodyLawful

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalExcepted w := by
  exact Or.inl ⟨hf.f2, ha.a1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    response := some .refused
    inCustody := true
    actDate := some 20120529
    custodyLawful := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013도8481-2 — 검증용(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s14] 원문: "결국 파출소에서의 위 측정불응행위만으로 음주측정불응죄가 성립한다고 볼 수 없다"

이 판결이 스스로 세운 법리로 증명함: refusal_clear
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "같은 날 06:10경 피고인을 상대로 음주측정을 요구하였는데, 피고인은 후배가 운전한 것이라고 하면서 음주측정을 거부한 사실" -/
  f1 : w.response = some .refused
  /-- [s12] 원문: "2012. 5. 29. 05:21경 폭행 신고를 받고" -/
  f2 : w.actDate = some 20120529

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s14] 원문: "음주측정에 응할 의사가 없음을 객관적으로 명백하다고 인정할 수 있을 정도로 명시적이고도 적극적으로 표명한 것이라고 할 수 없으므로" -/
  a1 : ¬ w.refusalClear

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : RefusalExcepted w := by
  exact Or.inr (Or.inl ⟨Or.inl hf.f1, ha.a1⟩)

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    response := some .refused
    actDate := some 20120529
    refusalClear := False }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.Crim.DrunkDriving.Cases.C2013Do8481
