import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 2022-01-27 선고 2018므11273 (친생자관계존재확인)

원문: precedent-kr `가사/대법원/대법원_2022-01-27_2018므11273.md` (sha256 `a72e1ed7284660d0…`).
문장 대장: `docs/parent847/ledger/2018므11273.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C2018Meu11273

namespace I1

/-!
## 쟁점 2018므11273-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s10] 원문: "원심의 위와 같은 판단에 상고이유 주장과 같이 민법 제865조에 따른 친생자관계존재확인의 소에 관한 법리를 오해하는 등으로 판결에 영향을 미친 잘못이 없다"

**미증명** (no_facts): 망 소외인이 피고를 인지한 적이 없다는 사실(w.recognized = some false)을 말하는 구절이 없다. 판결은 피고가 혼인외 출생자라는 것만 들어 부적법하다고 했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "피고와 망 소외인 사이에 친생자관계가 존재한다는 확인을 구하는 이 사건 소" -/
  f1 : w.suit = some .parentage
  /-- [s9] 원문: "피고가 망 소외인의 혼인외 출생자이므로" -/
  f2 : w.outOfWedlockFather = true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.suit = some .parentage ∧ w.outOfWedlockFather = true := by
  exact ⟨hf.f1, hf.f2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    suit := some .parentage
    outOfWedlockFather := true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.Parentage.Cases.C2018Meu11273
