import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1985-01-29 선고 84므109 (친생자관계부존재확인)

원문: precedent-kr `가사/대법원/대법원_1985-01-29_84므109.md` (sha256 `f6873bb11bb3cda3…`).
문장 대장: `docs/parent847/ledger/84므109.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C84Meu109

namespace I1

/-!
## 쟁점 84므109-1 — hold-out(사후 검증)

법원의 결론: 그 소(청구)는 허용되지 않는다
[s15] 원문: "친생자관계부존재확인을 구한 이 사건 청구는 부적법하다"

**미증명** (no_facts): 추정의 요건을 갖추었다는 것까지는 서지만(부분 증명), 소가 허용되지 않는다는 결론에는 추정을 깨뜨린 확정판결·확정심판이 없고 허가로 풀리지도 않았다는 사실이 있어야 한다. 판결문은 친생부인의 소에 의한 청구를 하지 않았다고만 적었고(s14) 그런 재판·허가가 없다는 구절은 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "친생자관계부존재확인을 구한 이 사건 청구" -/
  f1 : w.suit = some .nonParentage
  /-- [s10] 원문: "인은 법률상 부부인 신분관계가 계속중에 피청구인을 포태하여 출산하였고" -/
  f2 : w.conception = some .inMarriage
  /-- [s11] 원문: "청구외인이 동서하였다는 것이므로" -/
  f3 : w.living = some .together

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : Presumed w := by
  exact presumed_of w hf.f2 (Or.inl hf.f3)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .nonParentage
    conception := some .inMarriage
    living := some .together }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C84Meu109
