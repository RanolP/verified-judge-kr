import VerifiedJudgeKr.PIT.OneHouse.Rules

/-!
# 대법원 1992-04-28 선고 91누12523 (양도소득세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1992-04-28_91누12523.md` (sha256 `2ff61979dd6f47b2…`).
문장 대장: `docs/pit_onehouse/ledger/91누12523.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.OneHouse.Cases.C91Nu12523

namespace I1

/-!
## 쟁점 91누12523-1 — 두 번째 hold-out(사후 검증)

법원의 결론: 비과세하지 않는다(과세)
[s9] 원문: "양도소득세가 부과되지 아니하는 1세대 1주택에 해당되지 않는 것이라는 취지로 판단한 것은 정당한 것으로 수긍이 되고"

**미증명** (rule_gap): 법원은 구 시행령(영 제12509호 전) 제15조 제1항 제2호의 3년 이상 보유는 양도 주택 취득일 이후 다른 주택을 취득한 사실이 없는 것으로 확인될 때에만 적용된다고 보아 과세로 판단했다. 규칙(PeriodBy의 영 제11156호 구간)은 HoldBy w e 3만 보고 이 요건을 담고 있지 않다. 취득일·보유기간·다른 주택의 취득일과 처분일을 인정한 구절도 없고('3년 이상이라고 하더라도', '처분함으로써 … 유일한 주택이었다고 하더라도'는 가정적 설시), 양도시기는 파기환송으로 정해지지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1988.12.26. 법률 제4019호로 개정되기 전의 것) 제5조" -/
  f1 : w.lawBefore = some 4019
  /-- [m1] 원문: "같은법시행령(1988.8.25. 대통령령 제12509호로 개정되기 전의 것) 제15조" -/
  f2 : w.decreeBefore = some 12509

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고들 부부가 생계를 같이하는 가족과 함께 구성하는 1세대로서 이 사건 부동산에 1년 이상 거주하였음을 인정하지 아니한 점)에 관한 원심의 인정판단은, 원심판결이 설시한 증거관계에 비추어 볼 때 정당한 것으로 수긍이 되고" -/
  a1 : ¬ Res w 12

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4019
    decreeBefore := some 12509 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base, Res]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.OneHouse.Cases.C91Nu12523
