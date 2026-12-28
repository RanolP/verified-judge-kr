import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2013-10-11 선고 2012두10833 (도로점용료 부과처분 취소)

원문: precedent-kr `일반행정/대법원/대법원_2013-10-11_2012두10833.md` (sha256 `a4b225778faad473…`).
문장 대장: `docs/stateprop72/ledger/2012두10833.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2012Du10833

namespace I1

/-!
## 쟁점 2012두10833-1 — 검증용(사후 검증)

법원의 결론: 그 토지를 점용료의 기준 토지로 삼을 수 있다
[s11] 원문: "원심이 위 시행령 조항이 유효함을 전제로 앞서 본 취지와 같이 해석·적용한 것은 정당하고"

**미증명** (no_facts): 이 사건에서 기준으로 삼은 토지가 점용 부분과 닿아 있는지(refTouches), 도로부지가 아닌지(refIsRoad)를 말하는 인정사실이 없다. 판결문은 시행령 조항의 해석과 효력만 적었다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로법" -/
  f1 : w.regime = .road
  /-- [s10] 원문: "위 시행령 조항에서 점용료 산정의 기준 토지를 ‘도로점용 부분과 닿아 있는 토지(도로부지는 제외한다)’로 규정한 것" -/
  f2 : w.refRule = some .touching

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    refRule := some .touching }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2012Du10833
