import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2023-12-21 선고 2023두53799 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2023-12-21_2023두53799.md` (sha256 `7a6518ea7722d5cc…`).
원심: 수원고등법원 2023-09-08 선고 2022누15178, precedent-kr `세무/하급심/수원고등법원_2023-09-08_2022누15178.md` (sha256 `d1d42dd7d0624e55…`).
제1심: 수원지방법원 2022-10-26 선고 2021구단7055, precedent-kr `세무/하급심/수원지방법원_2022-10-26_2021구단7055.md` (sha256 `ed31f5082ae027fa…`).
문장 대장: `docs/pit_onehouse/ledger/2023두53799.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2023Du53799

namespace I1

/-!
## 쟁점 2023두53799-1 — 옛 검증용(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s17] 원문: "이러한 원심의 판단은 정당하고"

이 판결이 스스로 세운 법리로 증명함: inherit_same_household
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2020. 8. 18. 법률 제17477호로 개정되기 전의 것) 제89조 제1항 제3호 (나)목" -/
  f1 : w.lawBefore = some 17477
  /-- [m1] 원문: "구 소득세법 시행령(2020. 2. 11. 대통령령 제30395호로 개정되기 전의 것) 제155조 제2항, 제3항" -/
  f2 : w.decreeBefore = some 30395
  /-- [제1심 수원지방법원 2022-10-26 선고 2021구단7055 · b14] 원문: "원고는 2019. 11. 15. 이 사건 양도주택을 양도하면서"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b17). 원심이 제1심을 인용(a10)했고 상고 기각(s19) -/
  f3 : w.transfer = some 20191115
  /-- [제1심 수원지방법원 2022-10-26 선고 2021구단7055 · b9] 원문: "원고의 배우자(소외 1)는 2013. 2. 23. 사망하였고, 상속인들의 협의분할에 의해 원고는 아래와 같이 상속받은"
  상급심에서 파기·배척되지 않음: 처분 경위의 다툼 없는 사실(b17). 상속받아 보유 중인 공동상속주택은 b11의 표에 있다(서울 양천구, 원고 1/2). 원심이 제1심을 인용(a10)했고 상고 기각(s19) -/
  f4 : ({ how := .inherited, acquired := some 20130223, decedent := some .spouse } : Holding) ∈ w.others

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  rintro (h | ⟨o, ⟨_, _, hu⟩, h⟩)
  · exact h _ hf.f4 (⟨Or.inl rfl, by simp [IsHouse], fun t ht => by rw [hf.f3] at ht; cases ht; simp [Holding.heldAt]⟩)
  · have he := hu _ hf.f4 (⟨Or.inl rfl, by simp [IsHouse], fun t ht => by rw [hf.f3] at ht; cases ht; simp [Holding.heldAt]⟩)
    subst he
    revert h
    simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, hf.f2, hf.f3, plusYears, plusMonths]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 17477
    decreeBefore := some 30395
    others := [{ how := .inherited, acquired := some 20130223, decedent := some .spouse }]
    transfer := some 20191115 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2023Du53799
