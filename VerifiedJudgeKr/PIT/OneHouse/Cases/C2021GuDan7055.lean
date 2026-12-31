import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 수원지방법원 2022-10-26 선고 2021구단7055 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/수원지방법원_2022-10-26_2021구단7055.md` (sha256 `ed31f5082ae027fa…`).
문장 대장: `docs/pit_onehouse/ledger/2021구단7055.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2021GuDan7055

namespace I1

/-!
## 쟁점 2021구단7055-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s48] 원문: "원고의 이 사건 청구는 이유 없으므로 이를 기각한다"

이 판결이 스스로 세운 법리로 증명함: inherit_same_household
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.decreeBefore = none
  /-- [s14] 원문: "원고는 2019. 11. 15. 이 사건 양도주택을 양도하면서" -/
  f2 : w.transfer = some 20191115
  /-- [s14] 원문: "원고는 2019. 11. 15. 이 사건 양도주택을 양도하면서" -/
  f3 : w.subject = .house
  /-- [s11] 원문: "1서울 종로구 (주소 1 생략)1991. 9. 30.원고2014. 6. 30.○○동 주택2서울 양천구 (주소 2 생략)1992. 9. 5.원고(1/2), 아들 소외 2(1/2) (소외 2 거주)보유 중" -/
  f4 : ∃ d, w.others = [{ how := .inherited, acquired := some 20130223, disposed := some 20140630, decedent := d }, { how := .inherited, acquired := some 20130223, decedent := d }]
  /-- [s9] 원문: "원고의 배우자(소외 1)는 2013. 2. 23. 사망하였고" -/
  f5 : ∀ o, o ∈ w.others → o.how = .inherited → o.decedent = some .spouse

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  obtain ⟨d, hl⟩ := hf.f4
  have hd := hf.f5 { how := .inherited, acquired := some 20130223, decedent := d } (by simp [hl]) rfl
  simp at hd
  subst hd
  have hm : ({ how := .inherited, acquired := some 20130223, decedent := some .spouse } : Holding) ∈ w.others := by simp [hl]
  apply not_oneHouse_of_not_single
  rintro (h | ⟨o, ⟨_, _, hu⟩, h⟩)
  · exact h _ hm ⟨Or.inl rfl, by simp [IsHouse], fun t ht => by rw [hf.f2] at ht; cases ht; simp [Holding.heldAt]⟩
  · have he := hu _ hm ⟨Or.inl rfl, by simp [IsHouse], fun t ht => by rw [hf.f2] at ht; cases ht; simp [Holding.heldAt]⟩
    subst he
    revert h
    simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, hf.f1, hf.f2, plusYears, plusMonths]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transfer := some 20191115
    others := [{ how := .inherited, acquired := some 20130223, disposed := some 20140630, decedent := some .spouse }, { how := .inherited, acquired := some 20130223, decedent := some .spouse }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2021GuDan7055
