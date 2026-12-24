import VerifiedJudgeKr.PIT.IncomeClass.Rules

/-!
# 대법원 2005-04-15 선고 2003두4089 (근로소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2005-04-15_2003두4089.md` (sha256 `9f543f2711c228cc…`).
문장 대장: `docs/pit20/ledger/2003두4089.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.IncomeClass.Cases.C2003Du4089

namespace I1

/-!
## 쟁점 2003두4089-1 — 보정용

법원의 결론: 과세(원천징수)의 소득 구분이 적법하다
[s8] 원문: "이 사건 기밀비와 업무추진비는 실질적으로 근로 제공의 대가에 해당하거나"

**미증명** (rule_gap): 업무추진비가 시행령 제38조 제1항 제1호의 "기밀비·교제비 기타 이와 유사한 명목"이라고 법원이 말하지 않았다. 법원은 근로 대가·밀접 관련으로 설명했는데 그 판단은 정의라 받지 않는다. 조문이 이름을 든 기밀비 부분만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "소득세법 제20조, 소득세법시행령 제38조 제1항" -/
  f1 : w.era.isSome = true
  /-- [s8] 원문: "원고 소속 임직원들에게 지급된" -/
  f2 : w.laborProvided = some true
  /-- [s8] 원문: "이 사건 기밀비" -/
  f3 : w.expenseNamed = some true
  /-- [s8] 원문: "원고 소속 임직원들이 이 사건 기밀비와 업무추진비를 업무와 관련하여 지출하였다고 볼만한 아무런 자료도 없는" -/
  f4 : w.workUseShown = some false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : UnaccountedExpense w := by
  exact ⟨hf.f1, hf.f2, hf.f3, hf.f4⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    era := some .y2001
    laborProvided := some true
    expenseNamed := some true
    workUseShown := some false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.IncomeClass.Cases.C2003Du4089
