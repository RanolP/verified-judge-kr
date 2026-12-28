import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2009-12-10 선고 2007두21853 (변상금부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2009-12-10_2007두21853.md` (sha256 `4f968be43312daf2…`).
문장 대장: `docs/stateprop72/ledger/2007두21853.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2007Du21853

namespace I1

/-!
## 쟁점 2007두21853-1 — 검증용(사후 검증)

법원의 결론: 규칙이 다루지 않는 결론
[s16] 원문: "도로점용료가 감면되는 자에 대해서는 무단점용에 따른 변상금을 산정할 때에도 감면된 도로점용료를 기준으로 하여야 한다는 원고의 주장을 배척한 것은 정당하고"

**미증명** (rule_gap): 변상금의 바탕이 되는 점용료가 감면하기 전의 점용료라는 법리(s15)가 규칙에 없다. properFee는 정당한 점용료의 금액만 담아 감면 전후를 가리지 못하고, 판결문에 금액도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로법" -/
  f1 : w.regime = .road
  /-- [s12] 원문: "이 사건 변상금부과처분의 대상이 된 도로점용부분에 대해 적법한 점용허가가 없었다고 인정한 것은 정당하다" -/
  f2 : w.permit = some .never
  /-- [s9] 원문: "이 사건 처분서에서도 처분의 근거 법령, 불복에 관한 사항, 점용내역, 지번, 납부금액, 납부기한, 산출근거, 지목 등 변상금 부과와 관련한 가능한 모든 사항을 적시하였던 점" -/
  f3 : w.basisShown = some true

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    permit := some .never
    basisShown := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2007Du21853
