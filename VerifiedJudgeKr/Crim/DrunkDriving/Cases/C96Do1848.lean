import VerifiedJudgeKr.Crim.DrunkDriving.Rules

/-!
# 대법원 1996-10-25 선고 96도1848 (교통사고처리특례법위반)

원문: precedent-kr `형사/대법원/대법원_1996-10-25_96도1848.md` (sha256 `f1c3773e9f392728…`).
문장 대장: `docs/dui44/ledger/96도1848.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.DrunkDriving.Cases.C96Do1848

namespace I1

/-!
## 쟁점 96도1848-1 — hold-out(사후 검증)

법원의 결론: 죄가 성립하지 않는다(무죄 판단을 수긍하거나 유죄 판단을 파기)
[s13] 원문: "도로교통법 제41조 제1항의 규정을 위반하여 운전한 것으로 볼 수 없다고 판시한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: closed_premises
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s13] 원문: "이 사건 교통사고가 발생한 장소는 교육기관인 성균관대학 구내에 있는 길로서" -/
  f3 : w.place = some .premises
  /-- [s13] 원문: "도로교통법 제41조 제1항" -/
  f4 : w.citesArt41 = true
  /-- [s13] 원문: "정·후문에서 수위 및 주차관리 근로학생의 엄격한 통제하에서 교직원외 일반인과 학생들의 차량출입을 통제하면서, 다만 교직원과 학교업무에 용무가 있는 자들의 차량만으로 용무를 확인하여 운전면허증을 수위실에 보관시킨 후 출입증을 교부하여 이를 부착한 상태로 출입 및 주차를 허용하고 있고, 용무가 없는 일반인이나 중·고등학생의 보행출입도 통제하고 있으며" -/
  f5 : w.usersLimited = true
  /-- [s13] 원문: "교통질서 유지를 위하여 경찰 등에 의뢰한 바 없이 순찰하는 수위 등이 자주적으로 관리·통제하고 있는 사실을 인정할 수 있으므로" -/
  f6 : w.selfManaged = true

theorem holding (w : World) (hf : Findings w) : ¬ DrunkDriving w := by
  have ho : ¬ OpenPlace w := fun h => h.2 ⟨hf.f5, hf.f6⟩
  refine not_drunk_of_not_place w ?_
  simp [PlaceOk, OffRoadIncluded, OnRoad, byVersion, hf.f1, hf.f2, hf.f4, hf.f3, ho]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    place := some .premises
    citesArt41 := true
    usersLimited := true
    selfManaged := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C96Do1848
