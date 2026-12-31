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

법원의 결론: 무단점용의 변상금은 감면하기 전의 점용료를 바탕으로 세고 감면하지 않는다
[s16] 원문: "도로점용료가 감면되는 자에 대해서는 무단점용에 따른 변상금을 산정할 때에도 감면된 도로점용료를 기준으로 하여야 한다는 원고의 주장을 배척한 것은 정당하고"

이 판결이 스스로 세운 법리로 증명함: unreduced_fee
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 도로법" -/
  f1 : w.regime = .road
  /-- [s12] 원문: "이 사건 변상금부과처분의 대상이 된 도로점용부분" -/
  f2 : w.act = some .levySurcharge
  /-- [s12] 원문: "적법한 점용허가가 없었다고 인정한 것은 정당하다" -/
  f3 : w.permit = some .never

theorem holding (w : World) (hf : Findings w) : FeeReductionBarred w := by
  exact ⟨hf.f1, hf.f2, by simp [Unpermitted, hf.f3]⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    act := some .levySurcharge
    permit := some .never }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2007Du21853
