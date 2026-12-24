import VerifiedJudgeKr.CIT.Disposition.Rules

/-!
# 대법원 2012-11-29 선고 2010두7796 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-29_2010두7796.md` (sha256 `0d2af5e4baac535d…`).
문장 대장: `docs/cit67/ledger/2010두7796.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Disposition.Cases.C2010Du7796

namespace I1

/-!
## 쟁점 2010두7796-1 — 보정용

법원의 결론: 처분(과세)을 위법하다고 보았다
[s12] 원문: "원심의 위와 같은 사실인정과 판단은 정당한 것으로 수긍이 가고"

**미증명** (rule_gap): 상대방에 대한 손해배상청구권 등을 갖고 있다가 회수한 가공경비는 유보되어 있다는 판단이다. 일반 법리 문장이 없어 규칙에 넣지 않았다. 규칙의 '특별한 사정'(retained)을 전제로 받으면 결론과 같은 말이다. 사후 회수는 영향이 없다는 다른 판결들의 법리와의 경계는 사람 확인이 필요하다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "용역의 제공 없이 지급된 가공경비라는 것이 밝혀지자" -/
  f1 : w.booking = some .fakeExpense

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    booking := some .fakeExpense }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Disposition.Cases.C2010Du7796
