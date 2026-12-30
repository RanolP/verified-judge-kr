import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2021-09-09 선고 2021므13293 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_2021-09-09_2021므13293.md` (sha256 `2c920510b5c28c2f…`).
문장 대장: `docs/parent847/ledger/2021므13293.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2021Meu13293

namespace I1

/-!
## 쟁점 2021므13293-1 — 보정용

법원의 결론: 친생부인의 소를 거치지 않고 다툴 수 있다
[s24] 원문: "원고는 망인에 대하여 친생추정이 미치지 아니한다"

**미증명** (no_facts): 판결문은 출생 무렵 동거하지 않았다고만 적고 "그 판시와 같이"로 줄여, 해외 체류·사실상 이혼에 따른 별거·왕래 없는 별거 가운데 어느 모습이었는지 인정한 구절이 없다. "동거가 결여되어 포태할 수 없는 것이 외관상 명백하다"(s24)는 다툰 점에 대한 결론이라 전제로 받지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s25] 원문: "원고는 망인과의 친생자관계부존재확인의 소를 제기할 수 있고" -/
  f1 : w.suit = some .nonParentage
  /-- [s24] 원문: "원고는 망인에 대하여" -/
  f2 : w.plaintiff = some .child
  /-- [s10] 원문: "소외인과 망인이 원고의 출생 무렵 동거하지 아니하였다고 판단되므로" -/
  f3 : w.living ≠ some .together

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    plaintiff := some .child }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2021Meu13293
