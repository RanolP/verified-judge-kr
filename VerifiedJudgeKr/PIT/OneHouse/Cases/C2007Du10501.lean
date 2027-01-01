import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2008-06-12 선고 2007두10501 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-06-12_2007두10501.md` (sha256 `05cb4f3333d14e1e…`).
문장 대장: `docs/pit_onehouse/ledger/2007두10501.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007Du10501

namespace I1

/-!
## 쟁점 2007두10501-1 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s22] 원문: "구 시행령 제155조 제1항의 일시적 2주택 비과세대상에 해당한다고 판단하였는바, 이와 같은 원심의 판단은 앞서 본 법리와 관련 규정에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: member_right_temp, right_no_single_at_approval
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m2] 원문: "구 소득세법 시행령(2003. 6. 30. 대통령령 제18044호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 18044
  /-- [s21] 원문: "위 사업계획에 따라 취득한 이 사건 분양권을 2003. 6. 29. 양도한 사실" -/
  f3 : w.subject = .memberRight
  /-- [s21] 원문: "원고가 1985. 5. 16. 이 사건 구주택을, 1999. 8. 20. 인천아파트를 각 취득하여" -/
  f4 : w.acquired = some 19850516
  /-- [s21] 원문: "2001. 4. 28. 이 사건 구주택에 대한 재건축사업계획이 승인되자" -/
  f5 : w.approval = some 20010428
  /-- [s21] 원문: "이 사건 분양권을 2003. 6. 29. 양도한 사실" -/
  f6 : w.transfer = some 20030629
  /-- [s21] 원문: "1999. 8. 20. 인천아파트를 각 취득하여 순차 거주하였고, 2001. 4. 28. 이 사건 구주택에 대한 재건축사업계획이 승인되자 2002. 6. 5. 인천아파트를 양도하였다가 2002. 12. 12. 이 사건 신주택을 취득하여 이주한 후 위 사업계획에 따라 취득한 이 사건 분양권을 2003. 6. 29. 양도한 사실" -/
  f7 : ∃ m, w.others = [{ acquired := some 19990820, disposed := some 20020605 }, { acquired := some 20021212, movedIn := some m }] ∧ 20021212 ≤ m ∧ m ≤ 20030629

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  obtain ⟨m, ho, hm1, hm2⟩ := hf.f7
  refine ⟨by simp [SubjectOk, hf.f3], Or.inr ⟨{ acquired := some 20021212, movedIn := some m }, ⟨by simp [ho], ?_, ?_⟩, Or.inl ⟨by simp, 20021212, 20030629, rfl, hf.f6, ⟨19850516, Or.inl hf.f4, by decide⟩, ?_, ?_⟩⟩, 20010428, Or.inr (Or.inl ⟨hf.f3, by simp [On, hf.f2, hf.f6], hf.f5⟩), ?_⟩
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f6]
  · intro o' ho' hc
    simp [ho] at ho'
    rcases ho' with h | h
    · subst h
      simp [Counts, Holding.heldAt, hf.f6] at hc
    · exact h
  · intro o' ho'
    simp [ho] at ho'
    rcases ho' with h | h
    · subst h
      exact Or.inr (by simp [Holding.heldAt])
    · exact Or.inl h
  · simp [TempWindow, On, Off, plusYears, hf.f2, hf.f6]
  · simp [PeriodBy, On, Off, ResArea, HoldBy, plusYears, hf.f2, hf.f4, hf.f6]
    exact Or.inl ⟨19850516, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 18044
    subject := .memberRight
    acquired := some 19850516
    approval := some 20010428
    transfer := some 20030629
    others := [{ acquired := some 19990820, disposed := some 20020605 }, { acquired := some 20021212, movedIn := some 20021212 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두10501-2 — 보정용

법원의 결론: 1세대1주택으로 비과세한다
[s22] 원문: "구 시행령 제155조 제1항의 일시적 2주택 비과세대상에 해당한다고 판단하였는바, 이와 같은 원심의 판단은 앞서 본 법리와 관련 규정에 비추어 정당하고"

이 판결이 스스로 세운 법리로 증명함: member_right_temp, right_no_single_at_approval
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m2] 원문: "구 소득세법 시행령(2003. 6. 30. 대통령령 제18044호로 개정되기 전의 것) 제154조 제1항" -/
  f2 : w.decreeBefore = some 18044
  /-- [s21] 원문: "위 사업계획에 따라 취득한 이 사건 분양권을 2003. 6. 29. 양도한 사실" -/
  f3 : w.subject = .memberRight
  /-- [s21] 원문: "원고가 1985. 5. 16. 이 사건 구주택을, 1999. 8. 20. 인천아파트를 각 취득하여" -/
  f4 : w.acquired = some 19850516
  /-- [s21] 원문: "2001. 4. 28. 이 사건 구주택에 대한 재건축사업계획이 승인되자" -/
  f5 : w.approval = some 20010428
  /-- [s21] 원문: "이 사건 분양권을 2003. 6. 29. 양도한 사실" -/
  f6 : w.transfer = some 20030629
  /-- [s21] 원문: "1999. 8. 20. 인천아파트를 각 취득하여 순차 거주하였고, 2001. 4. 28. 이 사건 구주택에 대한 재건축사업계획이 승인되자 2002. 6. 5. 인천아파트를 양도하였다가 2002. 12. 12. 이 사건 신주택을 취득하여 이주한 후 위 사업계획에 따라 취득한 이 사건 분양권을 2003. 6. 29. 양도한 사실" -/
  f7 : ∃ m, w.others = [{ acquired := some 19990820, disposed := some 20020605 }, { acquired := some 20021212, movedIn := some m }] ∧ 20021212 ≤ m ∧ m ≤ 20030629

theorem holding (w : World) (hf : Findings w) : OneHouse w := by
  obtain ⟨m, ho, hm1, hm2⟩ := hf.f7
  refine ⟨by simp [SubjectOk, hf.f3], Or.inr ⟨{ acquired := some 20021212, movedIn := some m }, ⟨by simp [ho], ?_, ?_⟩, Or.inl ⟨by simp, 20021212, 20030629, rfl, hf.f6, ⟨19850516, Or.inl hf.f4, by decide⟩, ?_, ?_⟩⟩, 20010428, Or.inr (Or.inl ⟨hf.f3, by simp [On, hf.f2, hf.f6], hf.f5⟩), ?_⟩
  · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f6]
  · intro o' ho' hc
    simp [ho] at ho'
    rcases ho' with h | h
    · subst h
      simp [Counts, Holding.heldAt, hf.f6] at hc
    · exact h
  · intro o' ho'
    simp [ho] at ho'
    rcases ho' with h | h
    · subst h
      exact Or.inr (by simp [Holding.heldAt])
    · exact Or.inl h
  · simp [TempWindow, On, Off, plusYears, hf.f2, hf.f6]
  · simp [PeriodBy, On, Off, ResArea, HoldBy, plusYears, hf.f2, hf.f4, hf.f6]
    exact Or.inl ⟨19850516, Or.inl rfl, by decide⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 18044
    subject := .memberRight
    acquired := some 19850516
    approval := some 20010428
    transfer := some 20030629
    others := [{ acquired := some 19990820, disposed := some 20020605 }, { acquired := some 20021212, movedIn := some 20021212 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2007Du10501
