import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1993-07-13 선고 92누16546 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-07-13_92누16546.md` (sha256 `2cf1b6aae62523ce…`).
문장 대장: `docs/pit_onehouse/ledger/92누16546.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C92Nu16546

namespace I1

/-!
## 쟁점 92누16546-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s9] 원문: "부득이한 사유로 인한 것인지의 여부에 관하여는 심리판단하지 아니한 채"

**미증명** (court_undetermined): 대법원은 부득이한 사유가 있으면 거주 사실 유무를 묻지 않는다는 법리만 밝히고, 부득이한 사유(구 시행규칙 제6조 제4항 제1호)에 해당하는지는 원심이 심리하지 않았다는 이유로 파기환송했다. 부득이한 사유에 관한 법원의 판단(unavoidable)이 없어 비과세·과세 어느 쪽도 정해지지 않았다. 원심이 인정한 '보유기간 5년 미달'은 취득일·양도일이 판결문에 없어 옮기지 못했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.decreeBefore = none
  /-- [판결문 전체] 해당 표기가 없다. -/
  f3 : w.transfer = none
  /-- [s9] 원문: "원고가 이 사건 아파트에서 실제로 거주한 사실이 없다" -/
  f4 : w.subject = .house
  /-- [s9] 원문: "원고가 이 사건 아파트에서 실제로 거주한 사실이 없다" -/
  f5 : w.apartment = true
  /-- [s9] 원문: "원고가 이 사건 아파트에서 실제로 거주한 사실이 없다" -/
  f6 : w.resMonths = some 0

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    apartment := true
    resMonths := some 0 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C92Nu16546
