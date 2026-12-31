import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대전고등법원 2004-08-27 선고 2004누662 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/대전고등법원_2004-08-27_2004누662.md` (sha256 `9dc466f8d4649cde…`).
문장 대장: `docs/pit_onehouse/ledger/2004누662.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2004Nu662

namespace I1

/-!
## 쟁점 2004누662-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s32] 원문: "구 소득세법시행령 제155조 제2항에 해당하지 않는다 할 것이다"

이 판결이 스스로 세운 법리로 증명함: spouse_same_household
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s18] 원문: "원고는 2002. 2. 4. 위 ①주택을 양도하였으며" -/
  f3 : w.transfer = some 20020204
  /-- [s18] 원문: "원고는 2002. 2. 4. 위 ①주택을 양도하였으며" -/
  f4 : w.subject = .house
  /-- [s16] 원문: "1999. 3. 12. 화성시 비봉면 삼화리 586 건물(이하 ‘③주택’이라 한다)을 취득하고, 1999. 3. 22. 위 백성훈과 결혼하였으며, 1999. 8. 14. 위 백성훈의 사망으로 위 ①주택 및 ②주택을 상속받은 다음, 2002. 1. 3. 위 ③주택을 양도하였으나" -/
  f5 : w.others = [{ how := .inherited, acquired := some 19990814 }, { acquired := some 19990312, disposed := some 20020103 }]
  /-- [s16] 원문: "1999. 3. 22. 위 백성훈과 결혼하였으며" -/
  f6 : w.marriage = some 19990322
  /-- [s16] 원문: "1999. 3. 12. 화성시 비봉면 삼화리 586 건물(이하 ‘③주택’이라 한다)을 취득하고, 1999. 3. 22. 위 백성훈과 결혼하였으며, 1999. 8. 14. 위 백성훈의 사망으로 위 ①주택 및 ②주택을 상속받은 다음" -/
  f7 : w.estate = some { decedent := .spouse, heirHouses := 1, decedentHouses := 2 }

theorem holding (w : World) (hf : Findings w) : InheritedSaleBarred w := by
  exact ⟨by simp [On, hf.f2, hf.f3], by simp [Off, hf.f2, hf.f3], hf.f4, _, hf.f7, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20020204
    others := [{ how := .inherited, acquired := some 19990814 }, { acquired := some 19990312, disposed := some 20020103 }]
    marriage := some 19990322
    estate := some { decedent := .spouse, heirHouses := 1, decedentHouses := 2 } }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2004누662-2 — 두 번째 hold-out(사후 검증)

법원의 결론: 1세대1주택으로 비과세한다
[s39] 원문: "원고의 ①주택의 양도는 양도소득세 비과세 대상임에도 불구하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s18] 원문: "원고는 2002. 2. 4. 위 ①주택을 양도하였으며" -/
  f3 : w.transfer = some 20020204
  /-- [s18] 원문: "원고는 2002. 2. 4. 위 ①주택을 양도하였으며" -/
  f4 : w.subject = .house
  /-- [s16] 원문: "1999. 3. 12. 화성시 비봉면 삼화리 586 건물(이하 ‘③주택’이라 한다)을 취득하고, 1999. 3. 22. 위 백성훈과 결혼하였으며, 1999. 8. 14. 위 백성훈의 사망으로 위 ①주택 및 ②주택을 상속받은 다음, 2002. 1. 3. 위 ③주택을 양도하였으나" -/
  f5 : w.others = [{ how := .inherited, acquired := some 19990814 }, { acquired := some 19990312, disposed := some 20020103 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s37] 원문: "양도 당시 원고는 농촌주택(②주택)과 일반주택(①주택)을 각각 1개씩 소유한 1세대이었으며, 원고는 그 전의 주택(③주택) 양도에 대하여 위 제7항의 비과세 혜택을 적용받은 바 없으므로 ①주택의 양도는 위 제7항에 의하여 비과세 대상이 된다" -/
  a1 : w.specialApplies { how := .inherited, acquired := some 19990814 }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Single w := by
  refine Or.inr ⟨{ how := .inherited, acquired := some 19990814 }, ⟨by simp [hf.f5], ?_, ?_⟩, Or.inr (Or.inl ⟨Or.inl rfl, ha.a1⟩)⟩
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
  · intro o' ho' hc
    simp [hf.f5] at ho'
    rcases ho' with h | h
    · exact h
    · subst h
      simp [Counts, Holding.heldAt, hf.f3] at hc

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20020204
    others := [{ how := .inherited, acquired := some 19990814 }, { acquired := some 19990312, disposed := some 20020103 }]
    specialApplies := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2004Nu662
