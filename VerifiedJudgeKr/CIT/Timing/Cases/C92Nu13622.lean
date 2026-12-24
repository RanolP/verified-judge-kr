import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1993-11-23 선고 92누13622 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1993-11-23_92누13622.md` (sha256 `1f1bf511286f61cf…`).
문장 대장: `docs/cit40/ledger/92누13622.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C92Nu13622

namespace I1

/-!
## 쟁점 92누13622-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 연불 매입의 이자가 취득원가가 아니라 당해 사업연도 비용이라는 구분 규칙이 없다. 1998년 이전 지급이자의 귀속 규칙도 약정 지급일뿐이고 지급일·기간이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "1987.8.1.부터 같은 해 12.31. 까지의 이자를 1987사업연도의 영업외 비용이라 하여 손금경리" -/
  f1 : w.item = Item.interestExpense
  /-- [s10] 원문: "그 부분에 대한 원고의 손금처리를 부인" -/
  f2 : w.disp = false

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.interestExpense
    disp := false }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C92Nu13622
