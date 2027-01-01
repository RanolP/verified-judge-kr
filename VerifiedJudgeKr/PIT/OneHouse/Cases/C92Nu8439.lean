import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-09-14 선고 92누8439 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-09-14_92누8439.md` (sha256 `f6561734631dd00f…`).
문장 대장: `docs/pit_onehouse/ledger/92누8439.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu8439

namespace I1

/-!
## 쟁점 92누8439-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "원심의 위 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s8] 원문: "1979.12.28. 소외인들과 함께 24세대의 연립주택을 신축하여 1980.2.경부터 1982.5.경까지 사이에 8세대를 분양하고 나머지 16세대는 분양이 되지 아니하여 이 중 원고 몫에 해당하는 이 사건 연립주택에 관하여 원고 명의로 소유권이전등기를 마친 다음 현재까지 이를 다른 사람에게 임대하고 있는 사실" -/
  f4 : ∃ a, w.others = [{ kind := .building, how := .built, acquired := a }]
  /-- [s8] 원문: "원고가 서울 성동구 광장동 소재 이 사건 주택의 양도에 있어" -/
  f5 : w.subject = .house

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "이 사건 연립주택은 주택판매사업의 재고상품이라고 볼 수 없고, 이는 양도소득세과세대상인 주택에 해당하므로" -/
  a1 : ∀ a, w.dwelling { kind := .building, how := .built, acquired := a }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  obtain ⟨a, ho⟩ := hf.f4
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { kind := .building, how := .built, acquired := a }
  · refine ⟨by simp [ho], ⟨Or.inl rfl, ?_, ?_⟩, ?_⟩
    · exact buildingHouse_of_old (by simp [TurnedRight, hf.f3]) (by simp [LawOn, hf.f1, hf.f3]) (Or.inl (ha.a1 a))
    · intro t ht
      simp [hf.f3] at ht
    · intro o' ho' _
      simpa [ho] using ho'
  · simp [TempOk, SpecialOk, MarriageOk, MergeOk, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    others := [{ kind := .building, how := .built }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ⟨none, ?_⟩, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu8439
