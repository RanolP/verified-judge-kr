import VerifiedJudgeKr.Gift.CapitalDeal.Rules

/-!
# 대법원 2026-04-30 선고 2025두35812 (증여세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-04-30_2025두35812.md` (sha256 `6a38a06d9ee104cf…`).
문장 대장: `docs/gift38/ledger/2025두35812.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.CapitalDeal.Cases.C2025Du35812

namespace I1

/-!
## 쟁점 2025두35812-1 — 검증용(사후 검증)

법원의 결론: 그 과세(또는 다툼 있는 요건)는 적법하다
[s20] 원문: "원심의 판단에 상고이유 주장과 같이 이 사건 법률 규정과 이 사건 시행령 규정에 관한 법리를 오해하거나 판단을 누락한 잘못이 없다"

**미증명** (rule_gap): 신주 인수를 포기한 법인이 30% 이상 출자한 법인의 이사가 특수관계인인지(영 제2조의2), 비자발적 포기도 포함되는지가 쟁점이다. 특수관계인 범위 규칙이 없고, 특수관계를 전제로 받으면 결론을 그대로 받는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "주주배정 방식에 의한 신주발행" -/
  f1 : w.basis = some .capIncrease

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := some .capIncrease }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.CapitalDeal.Cases.C2025Du35812
