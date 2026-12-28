import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1996-11-12 선고 96누7519 (토지분할거부처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1996-11-12_96누7519.md` (sha256 `8631fefbe0c40adf…`).
문장 대장: `docs/plan48/ledger/96누7519.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C96Nu7519

namespace I1

/-!
## 쟁점 96누7519-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s8] 원문: "시장·군수의 별도의 허가를 받을 필요 없이 그 분할이 가능하다고 할 것이다"

**미증명** (rule_gap): 옛 도시계획법의 토지분할 허가 범위와 확정판결에 의한 분할의 예외가 규칙에 없다. InPermitScope는 옛 법의 분할을 옮기지 않아 무조건 거짓이 되므로 ¬ InPermitScope w가 형식상 증명되지만, 법원의 이유와 무관한 증명이라 쓰지 않았다. 예외의 근거는 개정된 지적법시행령과 시행규칙(s8, s9)이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "개정 전의 도시계획법시행령 제5조 제3항 단서가 위 개정으로 삭제되었다고 하더라도" -/
  f1 : w.law = some .old
  /-- [s9] 원문: "위 확정판결에 따라 그 점유토지를 분할한 다음 소유권이전등기를 경료하기 위하여" -/
  f2 : w.act = some .split

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    act := some .split }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C96Nu7519
