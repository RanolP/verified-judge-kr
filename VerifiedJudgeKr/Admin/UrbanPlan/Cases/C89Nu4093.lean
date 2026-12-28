import VerifiedJudgeKr.Admin.UrbanPlan.Rules

/-!
# 대법원 1990-04-27 선고 89누4093 (도시계획사업실시계획인가처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1990-04-27_89누4093.md` (sha256 `f9d22e47575ecf6c…`).
문장 대장: `docs/plan48/ledger/89누4093.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Admin.UrbanPlan.Cases.C89Nu4093

namespace I1

/-!
## 쟁점 89누4093-1 — 검증용(사후 검증)

법원의 결론: 실시계획 인가가 위법하지 않다
[s13] 원문: "이 사건 처분이 공공이익의 비교형량을 그르친 위법이 있다고 할 수는 없을 것이다"

**미증명** (rule_gap): 실시계획 인가 단계의 공익 비교형량은 규칙에 없다. 시설결정이나 시행자 지정이 무효가 아니라는 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도시계획법 제12조, 제25조" -/
  f1 : w.law = some .old
  /-- [s10] 원문: "도로개설의 도시계획은 1972.6.30. 결정되었는데" -/
  f2 : w.decidedOn = some 19720630

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    law := some .old
    decidedOn := some 19720630 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Admin.UrbanPlan.Cases.C89Nu4093
