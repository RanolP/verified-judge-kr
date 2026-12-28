import VerifiedJudgeKr.Civil.CorpNullity.Rules

/-!
# 대법원 2016-03-24 선고 2015다71795 (주주권확인등청구)

원문: precedent-kr `민사/대법원/대법원_2016-03-24_2015다71795.md` (sha256 `f4d1bc737cf71cd3…`).
문장 대장: `docs/corpnull429/ledger/2015다71795.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Civil.CorpNullity.Cases.C2015Da71795

namespace I1

/-!
## 쟁점 2015다71795-1 — 검증용(사후 검증)

법원의 결론: 주권발행 전 주식 양도가 회사에 효력이 있다
[s11] 원문: "위 법리에 의하면 원고는 피고 회사에 대하여 그 명의개서를 청구할 수 있고"

**미증명** (no_facts): 회사 성립일이나 6월이 경과한 뒤의 양도라는 인정, 양도 당시 주권이 발행되어 있지 않았다는 인정이 판결문에 없다. 대법원은 6월 경과 뒤의 주권발행 전 양도에 관한 법리(s10)를 바로 적용했을 뿐이다. 양도 사실과 양도일만 옮길 수 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s11] 원문: "원고는 2010. 1. 18. 소외인으로부터 피고 회사의 주식을 양수하였으므로" -/
  f1 : w.transferMade = some true
  /-- [s11] 원문: "원고는 2010. 1. 18. 소외인으로부터 피고 회사의 주식을 양수하였으므로" -/
  f2 : w.transferOn = some 20100118

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    transferMade := some true
    transferOn := some 20100118 }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Civil.CorpNullity.Cases.C2015Da71795
