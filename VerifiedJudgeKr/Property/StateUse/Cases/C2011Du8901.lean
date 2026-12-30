import VerifiedJudgeKr.Property.StateUse.Rules

/-!
# 대법원 2011-09-29 선고 2011두8901 (계속도로점용료부과처분취소)

원문: precedent-kr `일반행정/대법원/대법원_2011-09-29_2011두8901.md` (sha256 `167d8a833e041807…`).
문장 대장: `docs/stateprop72/ledger/2011두8901.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Property.StateUse.Cases.C2011Du8901

namespace I1

/-!
## 쟁점 2011두8901-1 — 보정용

법원의 결론: 실제로 점용하지 않았다는 사정만으로는 점용료 부과가 위법하지 않다
[s22] 원문: "원고에게 점용료 납부의무가 없다거나 피고의 이 사건 점용료 부과처분이 위법하다고 볼 수 없다"

**미증명** (no_facts): 원고가 점용허가를 받았다는 말은 s22에서 원고의 주장을 소개하는 부분("…피고로부터 도로점용허가를 받았으나 … 위법하다는 취지로 주장하였음을 알 수 있는바")에만 있다. 법원이 허가 사실이나 문제 된 기간에 허가가 유효함을 따로 인정한 구절이 없어 permit = valid를 인정사실로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "도로법 제41조 제1항 등의 해석" -/
  f1 : w.regime = .road
  /-- [s22] 원문: "피고의 이 사건 점용료 부과처분" -/
  f2 : w.act = some .levyFee

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    regime := .road
    act := some .levyFee }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Property.StateUse.Cases.C2011Du8901
