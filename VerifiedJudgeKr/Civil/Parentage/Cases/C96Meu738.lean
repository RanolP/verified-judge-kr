import VerifiedJudgeKr.Civil.Parentage.Rules

/-!
# 대법원 1997-02-14 선고 96므738 (친생자관계존재확인)

원문: precedent-kr `가사/대법원/대법원_1997-02-14_96므738.md` (sha256 `92a7985aabf6fca4…`).
문장 대장: `docs/parent847/ledger/96므738.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.Parentage.Cases.C96Meu738

namespace I1

/-!
## 쟁점 96므738-1 — 보정용

법원의 결론: 그 소(청구)는 허용되지 않는다
[s11] 원문: "이 사건 소는 부적법하다고 하여 각하한 제1심판결을 유지하였음은 위에서 설시한 법리에 따른 것으로서 옳다고 여겨지고"

**미증명** (no_facts): 규칙(RecognitionOnly)은 부의 인지가 없었다는 사실(recognized = some false)을 요구하는데, 판결문은 사망한 부가 생전에 인지했는지를 적지 않았다. 부자관계는 인지로만 발생하고 존재확인의 소는 허용될 수 없다는 법리만 말한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "친생자관계가 존재한다는 확인을 구하는 이 사건 소" -/
  f1 : w.suit = some .parentage
  /-- [s11] 원문: "혼인외의 자로 출생하였으므로 피고들과 위 망인 사이에 친생자관계가 존재한다는 확인을 구하는 이 사건 소" -/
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

end VJK.Civil.Parentage.Cases.C96Meu738
