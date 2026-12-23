import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 서울행정법원 2007-06-28 선고 2006구단5703 (양도소득세부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2007-06-28_2006구단5703.md` (sha256 `bcfe4bc0f68781e7…`).
문장 대장: `docs/pit_onehouse/ledger/2006구단5703.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C2006GuDan5703

namespace I1

/-!
## 쟁점 2006구단5703-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s136] 원문: "이 사건 아파트의 양도가 1세대 1주택의 양도에 해당하지 아니한다고 보아 한 이 사건 처분은 적법하다"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 소득세법(2005. 12. 31. 법률 제7837호로 개정되기 전의 것, 이하 같다)" -/
  f1 : w.lawBefore = some 7837
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [s10] 원문: "2004. 10. 29.경 800,000,000원에 매도하였다" -/
  f3 : w.transfer = some 20041029
  /-- [s10] 원문: "1983. 6. 23.경 취득하여" -/
  f4 : w.acquired = some 19830623
  /-- [s17] 원문: "1976. 7. 14.경 위 지상에 지하 8.25㎡, 1층 69.33㎡의 주택 1동(이하 ‘이 사건 계쟁주택’이라 한다)과 축사 3동 및 부속사 1동을 신축하여 위 양도 당시까지 보유해 오고 있었다" -/
  f5 : w.others = [{ kind := .building, how := .built, acquired := some 19760714 }]
  /-- [s10] 원문: "2004. 10. 29.경 800,000,000원에 매도하였다" -/
  f6 : w.price = some 800000000
  /-- [s9] 원문: "한남하이츠아파트" -/
  f7 : w.apartment = true
  /-- [s10] 원문: "2년 이상 거주하면서 보유하다가" -/
  f8 : ∃ r, w.resMonths = some r ∧ 24 ≤ r

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s127] 원문: "언제든지 원고나 제3자가 주택으로 사용할 수 있는 상태에 있었다 할 것이므로 이는 주택으로 봄이 상당하다" -/
  a1 : w.dwelling { kind := .building, how := .built, acquired := some 19760714 }

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ OneHouse w := by
  apply not_oneHouse_of_not_single
  apply not_single_of_only w { kind := .building, how := .built, acquired := some 19760714 }
  · refine ⟨by simp [hf.f5], ?_, ?_⟩
    · refine ⟨Or.inl rfl, ?_, ?_⟩
      · simpa [IsHouse] using ha.a1
      · simp [Holding.heldAt, hf.f3]
    · intro o' ho' _
      simpa [hf.f5] using ho'
  · simp [TempOk, TempWindow, SpecialOk, MarriageOk, MergeOk, On, Off, MovedBy, plusYears, plusMonths, hf.f2, hf.f3]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 7837
    transfer := some 20041029
    acquired := some 19830623
    others := [{ kind := .building, how := .built, acquired := some 19760714 }]
    price := some 800000000
    apartment := true
    resMonths := some 24 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C2006GuDan5703
