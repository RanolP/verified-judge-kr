import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-05-09 선고 94누15165 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-05-09_94누15165.md` (sha256 `dfb03d2a72bd1f64…`).
문장 대장: `docs/pit_onehouse/ledger/94누15165.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C94Nu15165

namespace I1

/-!
## 쟁점 94누15165-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "같은 기간 내에 이 사건 신주택으로 주거를 이전한 사실이 없어 위 (1)의 요건을 갖추지는 못하였으므로, 이 사건 종전주택의 양도가 비과세요건이 충족되는 것이라 할 수는 없을 것"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994.12.22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s7] 원문: "1992.2.28. 종전주택을 소외인에게 양도하였으며" -/
  f3 : w.transfer = some 19920228
  /-- [s7] 원문: "원고가 아파트인 이 사건 종전주택을 1988.9.19. 취득하여 거주하던 중" -/
  f4 : w.apartment = true
  /-- [s7] 원문: "이 사건 종전주택을 1988.9.19. 취득하여" -/
  f5 : w.acquired = some 19880919
  /-- [s7] 원문: "1991.9.27. 아파트인 이 사건 신주택을 매수하고, 1992.2.28. 종전주택을 소외인에게 양도하였으며 1991.3.19. 이래로 해외근무를 해 왔으므로, 신주택에 이사하지 않고 있다가 해외근무를 마치고 입국한 후인 1993.6.29.에야 신주택에 입주한 사실" -/
  f6 : w.others = [{ how := .bought, acquired := some 19910927, movedIn := some 19930629 }]

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "같은법시행령 제15조 제1항 제3호 소정의 부득이한 사유로 인하여 3년 이상 거주하지는 못하였으나" -/
  a1 : w.unavoidable

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { how := .bought, acquired := some 19910927, movedIn := some 19930629 }
  · refine ⟨by simp [hf.f6], ?_, ?_⟩
    · simp [Counts, InHousehold, IsHouse, Holding.heldAt, hf.f3]
    · intro o' ho' _
      simpa [hf.f6] using ho'
  · simp [TempOk, TempWindow, TempTransitional1988, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f2, hf.f3, hf.f4]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    transfer := some 19920228
    apartment := true
    acquired := some 19880919
    others := [{ how := .bought, acquired := some 19910927, movedIn := some 19930629 }]
    unavoidable := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C94Nu15165
