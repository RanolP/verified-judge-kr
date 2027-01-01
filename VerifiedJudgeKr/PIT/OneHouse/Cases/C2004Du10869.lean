import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2005-12-23 선고 2004두10869 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-12-23_2004두10869.md` (sha256 `14c73cc8a7d11c83…`).
문장 대장: `docs/pit_onehouse/ledger/2004두10869.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2004Du10869

namespace I1

/-!
## 쟁점 2004두10869-1 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s9] 원문: "양도소득세 비과세대상이 된다는 취지로 판단한 것은 위의 법리에 따른 것으로서 정당하고"

이 판결이 스스로 세운 법리로 증명함: return_first_sale
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2002. 12. 18. 법률 제6781호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 6781
  /-- [m1] 원문: "구 소득세법 시행령(2003. 12. 30. 대통령령 제18173호로 개정되기 전의 것) 제155조 제7항, 제11항" -/
  f2 : w.decreeBefore = some 18173
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s9] 원문: "이 사건 양도 당시에는 1개의 일반주택과 1개의 귀농주택을 보유하여" -/
  f4 : w.others = [{ how := .rural }]
  /-- [s9] 원문: "1개의 다른 일반주택을 취득하였다가 양도한 것은 1세대 3주택 상태에서 양도한 것으로" -/
  f5 : w.priorSales = some [3]
  /-- [s9] 원문: "1개의 일반주택을 양도한 것이고 종전에 비과세 혜택을 받은 바 없으므로" -/
  f6 : w.subject = .house

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "1개의 일반주택과 1개의 귀농주택을 보유하고 있는 세대에 속하여 있으면서" -/
  a1 : w.returnFarm { how := .rural }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Single w := by
  refine Or.inr ⟨{ how := .rural }, ⟨by simp [hf.f4], ?_, ?_⟩, Or.inr (Or.inl ⟨Or.inr (Or.inl rfl), Or.inr ⟨Or.inl rfl, by simp [On, hf.f2, hf.f3], hf.f6, ha.a1, [3], hf.f5, by simp⟩⟩)⟩
  · simp [Counts, InHousehold, IsHouse, hf.f3]
  · intro o' ho' _
    simpa [hf.f4] using ho'

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 6781
    decreeBefore := some 18173
    others := [{ how := .rural }]
    priorSales := some [3]
    returnFarm := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2004Du10869
