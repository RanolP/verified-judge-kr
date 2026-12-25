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
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.actDate = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s13] 원문: "이 사건 교통사고가 발생한 장소는 교육기관인 성균관대학 구내에 있는 길로서" -/
  f3 : w.place = some .premises
  /-- [s13] 원문: "도로교통법 제41조 제1항" -/
  f4 : w.citesArt41 = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s13] 원문: "불특정 다수의 사람 또는 차량의 통행을 위하여 공개된 장소로 일반 교통경찰권이 미치는 공공성이 있는 곳으로는 볼 수 없어 도로교통법 제2조 제1호에서 말하는 도로로 볼 수 없다" -/
  a1 : ¬ w.openToPublic

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ DrunkDriving w := by
  refine not_drunk_of_not_place w ?_
  simp [PlaceOk, OffRoadIncluded, OnRoad, byVersion, hf.f1, hf.f2, hf.f4, hf.f3, ha.a1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    place := some .premises
    citesArt41 := true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.DrunkDriving.Cases.C96Do1848
