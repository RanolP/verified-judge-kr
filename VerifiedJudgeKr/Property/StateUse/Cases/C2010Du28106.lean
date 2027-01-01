import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2011-05-26 선고 2010두28106 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-05-26_2010두28106.md` (sha256 `73f05e31d1254716…`).
문장 대장: `docs/stateprop72/ledger/2010두28106.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2010Du28106

namespace I1

/-!
## 쟁점 2010두28106-1 — 검증용(사후 검증)

법원의 결론: 변상금 부과 대상이 아니다(부과처분이 위법하거나 당연무효라고 한 판결은 그것까지 목표로 한다)
[s9] 원문: "이 사건 각 도로가 일반인의 통행을 위한 도로로 실제 사용되어 온 사정만으로는 도로법의 적용을 받는 도로라고 할 수 없다"

**미증명** (no_facts): 도로법의 노선 지정·도로구역 결정이 있었다고 "인정할 자료는 없는 사실"만 있고, 도시계획법 등의 절차가 있었는지를 말하는 구절이 없다. 그것을 factualRoad로 적으면 구절보다 더 말하고, 그 차이가 다툰 점(도로법의 도로인지)을 정한다. 절차를 거치지 않은 도로이면 대상이 아니라는 데까지만 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "도로법 제94조에 의한 변상금 부과처분을 하였다가" -/
  f1 : w.regime = .road

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.property = some .factualRoad → ¬ Liable w := by
  intro h
  exact not_liable_of_factual_road w hf.f1 h

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2010Du28106
