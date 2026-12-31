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
[s18] 원문: "이와 같은 취지의 원심판단도 정당하다"

**미증명** (rule_gap): 매매대금과 따로 정한 연불 이자가 비용이라는 법리(85누937 등)는 "계약상 확정된 매매대금"을 요건으로 한다. 다툼은 나중에 감정가액으로 정하기로 한 이 계약의 매매대금이 계약일에 확정된 것인지였고, 확정됐다고 본 근거는 이 사건 적용 문장(s14, s19)뿐이라 일반 규칙으로 끌어낼 수 없다.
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
