import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 2008-09-25 선고 2007두8973 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-09-25_2007두8973.md` (sha256 `887afe06c57a15cc…`).
문장 대장: `docs/pit_onehouse/ledger/2007두8973.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2007Du8973

namespace I1

/-!
## 쟁점 2007두8973-1 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s11] 원문: "이 사건 종전주택의 양도에 대하여 시행령 제155조 제1항이 정한 양도소득세 비과세의 요건에 해당하지 아니한다고 판단한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: rebuild_union_not_other
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m1] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제155조 제1항" -/
  f2 : w.decreeBefore = some 19254
  /-- [s11] 원문: "2005. 3. 15. 이를 양도한 사실" -/
  f3 : w.transfer = some 20050315
  /-- [s11] 원문: "2002. 9. 24. 이 사건 종전주택을 취득하였다가" -/
  f4 : w.acquired = some 20020924
  /-- [s11] 원문: "2002. 9. 24. 이 사건 종전주택을 취득하였다가 위 신축아파트 취득 후 1년 내인 2005. 3. 15. 이를 양도한 사실" -/
  f5 : w.subject = .house
  /-- [s11] 원문: "원고가 1987. 11. 26. 이 사건 재건축아파트를 취득하여 보유하다가 2000. 9. 6. 재건축사업계획 승인 후 2004. 9. 30. 이 사건 신축아파트를 취득하였는데" -/
  f6 : w.others = [{ how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }]

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w := by
  have hs : ¬ Single w := by
    apply not_single_of_only w { how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }
    · refine ⟨by simp [hf.f6], ?_, ?_⟩
      · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
      · intro o' ho' _
        simpa [hf.f6] using ho'
    · have ht := not_temp_of_late (w := w) (o := { how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }) (a := 19871126) rfl hf.f3 (by decide) (by decide) (by decide)
      simp [ht, SpecialOk, MarriageOk, MergeOk]
  exact not_oneHouse_of_not_single w hs

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 19254
    transfer := some 20050315
    acquired := some 20020924
    others := [{ how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2007두8973-2 — 보정용

법원의 결론: 비과세하지 않는다(과세)
[s14] 원문: "구 시행령 제154조 제1항 단서 제2호 (다)목 및 구 시행규칙 제71조 제2항 제4호의 규정만이 적용될 뿐 이라는 원고의 주장을 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: excuse_needs_single, rebuild_union_not_other
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것) 제89조 제3호" -/
  f1 : w.lawBefore = some 7837
  /-- [m1] 원문: "구 소득세법 시행령(2005. 12. 31. 대통령령 제19254호로 개정되기 전의 것) 제155조 제1항" -/
  f2 : w.decreeBefore = some 19254
  /-- [s11] 원문: "2005. 3. 15. 이를 양도한 사실" -/
  f3 : w.transfer = some 20050315
  /-- [s11] 원문: "2002. 9. 24. 이 사건 종전주택을 취득하였다가" -/
  f4 : w.acquired = some 20020924
  /-- [s11] 원문: "2002. 9. 24. 이 사건 종전주택을 취득하였다가 위 신축아파트 취득 후 1년 내인 2005. 3. 15. 이를 양도한 사실" -/
  f5 : w.subject = .house
  /-- [s11] 원문: "원고가 1987. 11. 26. 이 사건 재건축아파트를 취득하여 보유하다가 2000. 9. 6. 재건축사업계획 승인 후 2004. 9. 30. 이 사건 신축아파트를 취득하였는데" -/
  f6 : w.others = [{ how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }]
  /-- [s14] 원문: "원고가 이 사건 종전주택의 양도일 현재 이 사건 신축아파트도 소유하고 있어" -/
  f7 : ∀ o, o ∈ w.others → o.disposed = none

theorem holding (w : World) (hf : Findings w) : ¬ OneHouse w ∧ ¬ OneHouseExcused w := by
  have hs : ¬ Single w := by
    apply not_single_of_only w { how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }
    · refine ⟨by simp [hf.f6], ?_, ?_⟩
      · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
      · intro o' ho' _
        simpa [hf.f6] using ho'
    · have ht := not_temp_of_late (w := w) (o := { how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }) (a := 19871126) rfl hf.f3 (by decide) (by decide) (by decide)
      simp [ht, SpecialOk, MarriageOk, MergeOk]
  exact ⟨fun d => hs d.2.1, fun d => hs d.2.1⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    decreeBefore := some 19254
    transfer := some 20050315
    acquired := some 20020924
    others := [{ how := .rebuiltOwn, priorAcquired := some 19871126, acquired := some 20040930 }] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.PIT.OneHouse.Cases.C2007Du8973
