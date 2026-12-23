import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1995-12-26 선고 95누6670 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-12-26_95누6670.md` (sha256 `6e2683d8ec157f4a…`).
문장 대장: `docs/pit_onehouse/ledger/95누6670.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C95Nu6670

namespace I1

/-!
## 쟁점 95누6670-1 — 옛 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s10] 원문: "이 사건 양도가 비과세대상에 해당한다고 한 원심판결에는 1세대1주택에 관한 법리를 오해한 위법이 있다고 하지 않을 수 없고"

**미증명** (no_facts): 판결문에 이 사건 아파트의 취득일과 양도일이 없다. 3년 거주는 없고 부득이한 사유도 부정되었지만, 5년 이상 보유(구 시행령 제15조 제1항)가 아니라는 인정사실이 없어 기간 요건 불충족을 증명할 수 없다. 양도일 표기가 없다는 것으로 기준일 부재를 증명하는 것은 법원의 이유가 아니어서 쓰지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1994. 12. 22. 법률 제4803호로 전문 개정되기 전의 것) 제5조 제6호 (자)목" -/
  f1 : w.lawBefore = some 4803
  /-- [m1] 원문: "구 소득세법시행령(1994. 12. 31. 대통령령 제14467호로 전문 개정되기 전의 것) 제15조 제1항 제3호" -/
  f2 : w.decreeBefore = some 14467
  /-- [s7] 원문: "해외근무 중 이 사건 아파트를 매수하였고" -/
  f3 : w.subject = .house ∧ w.apartment = true ∧ w.rebuilt = false ∧ w.selfBuilt = false
  /-- [s7] 원문: "원고는 이 사건 아파트의 보유기간 중 해외근무를 함으로써 이 사건 아파트에서 거주하지 못하였으므로" -/
  f4 : w.resMonths = some 0

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "위 규정에 의한 부득이한 사유로 인하여 3년 이상 거주하지 못하게 되는 경우에 해당한다고 할 수 없다" -/
  a1 : ¬ w.unavoidable

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ w.unavoidable ∧ ¬ Res w 36 := by
  exact ⟨ha.a1, by simp [Res, hf.f3, hf.f4]⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4803
    decreeBefore := some 14467
    apartment := true
    resMonths := some 0 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C95Nu6670
