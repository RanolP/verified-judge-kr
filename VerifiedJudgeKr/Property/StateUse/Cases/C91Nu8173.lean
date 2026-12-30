import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 1992-09-08 선고 91누8173 (도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_1992-09-08_91누8173.md` (sha256 `502d418654713b85…`).
문장 대장: `docs/stateprop72/ledger/91누8173.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C91Nu8173

namespace I1

/-!
## 쟁점 91누8173-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s13] 원문: "위 원고의 위 지하통로사용을 도로의 특정부분을 유형적, 고정적으로 특정한 목적을 위하여 사용하는 것이 아니라고는 단정할 수 없다"

**미증명** (court_undetermined): 대한주택공사의 지하통로 사용이 특별사용인지에 관하여 이 법원은 "아니라고는 단정할 수 없다"고만 하고 다시 심리하도록 파기환송했다. 점용이라고 결론을 낸 것이 아니다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "도로법 제40조" -/
  f1 : w.regime = .road
  /-- [s13] 원문: "위 새로운 지하출입통로를 지하보도와 지상을 통행하는 사람들 및 지하보도에서 원고신축건물 및 그 지하점포로 출입하고자 하는 사람들이 이용하고 있는 사실" -/
  f2 : w.use = some .contested

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    use := some .contested }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C91Nu8173
