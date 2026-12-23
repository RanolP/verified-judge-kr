import VerifiedJudgeKr.NTS.Appeal.Rules

/-!
# 대법원 1979-06-12 선고 79누51 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1979-06-12_79누51.md` (sha256 `5e1b82bf78580220…`).
문장 대장: `docs/nts55/ledger/79누51.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS.Appeal.Cases.C79Nu51

namespace I1

/-!
## 쟁점 79누51-1 — hold-out(사후 검증)

법원의 결론: 전심·기간 요건을 갖추어 적법하다(다투어진 요건만 판단한 쟁점은 그 요건을 갖추었다)
[s11] 원문: "피고의 본안전 항변을 이유없다 하여 이를 배척하고 있는 바, 위와 같은 원심의 판단조처는 정당하다 시인되고"

**미증명** (rule_gap): 법원의 결론은 '소정 기간 내에 형식을 갖춘 심판청구를 한 이상 보정요구 불응으로 각하되더라도 전심 요건을 갖춘 것'이라는 법리에 선 것인데, 규칙(Exhausted)에는 각하결정을 받은 청구를 전심을 거친 것으로 보는 법리가 없고 청구기간 준수(Proper)를 날짜로 요구한다. 판결문에는 심판청구일·처분 통지일·결정 통지일·제소일이 하나도 없다. 심판청구가 있었고 보정요구 불응으로 각하되었다는 점도 피고의 본안전 항변을 소개하는 구절(s11)에만 나와 인정사실로 옮기지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s20] 원문: "원고에게 피고가 부과한 1976년도 수시분 법인세 금 692,223원의 부과처분" -/
  f1 : w.tax = .national

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  World.base

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS.Appeal.Cases.C79Nu51
