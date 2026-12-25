import VerifiedJudgeKr.CIT.Timing.Rules

/-!
# 대법원 1983-03-08 선고 81누347 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1983-03-08_81누347.md` (sha256 `9dfd7bc9442bdee3…`).
문장 대장: `docs/cit40/ledger/81누347.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT.Timing.Cases.C81Nu347

namespace I1

/-!
## 쟁점 81누347-1 — hold-out(사후 검증)

법원의 결론: 처분(귀속 판단)이 위법하다

**미증명** (rule_gap): 인도하지 않았고 인도할 수 있는 상태도 아닌 상품은 그 사업연도에 속하지 않는다는 규칙(구법 제17조② 단서, 시행규칙 제14조)이 없다. 기준일이 없어 NotAttributed를 보일 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "제품을 생산 판매하고" -/
  f1 : w.item = Item.goods
  /-- [s13] 원문: "1977사업년도(1977.4.1부터 1978.3.31까지)" -/
  f2 : w.yStart = some 19770401
  /-- [s13] 원문: "1977사업년도(1977.4.1부터 1978.3.31까지)" -/
  f3 : w.yEnd = some 19780331

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    item := Item.goods
    yStart := some 19770401
    yEnd := some 19780331 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT.Timing.Cases.C81Nu347
