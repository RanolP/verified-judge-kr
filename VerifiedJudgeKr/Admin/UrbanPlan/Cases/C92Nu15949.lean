import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1994-06-14 선고 92누15949 (토지분할불가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1994-06-14_92누15949.md` (sha256 `65d91e6f91b77d36…`).
문장 대장: `docs/plan48/ledger/92누15949.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C92Nu15949

namespace I1

/-!
## 쟁점 92누15949-1 — 검증용(사후 검증)

법원의 결론: 허가를 받아야 하는 행위가 아니다
[s10] 원문: "시장,군수의 허가를 받을 필요없이 그 분할이 가능하다 할 것이다"

**미증명** (rule_gap): 옛 도시계획법의 토지분할 허가 범위와 확정판결에 의한 분할의 예외가 규칙에 없다. InPermitScope는 옛 법의 분할을 옮기지 않아 무조건 거짓이 되므로 ¬ InPermitScope w가 형식상 증명되지만, 법원의 이유와 무관한 증명이라 쓰지 않았다. 확정판결에 의한 분할인지, 건폐율·대지 안의 공지 기준에 미달하는지(s11)를 적을 어휘도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "도시계획법 제4조 제1항 제3호 및 동법시행령 제5조 제3항에서 규정하고 있는" -/
  f1 : w.law = some .old
  /-- [s11] 원문: "이 사건 토지를 분할할 경우" -/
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

end VJK.Admin.UrbanPlan.Cases.C92Nu15949
