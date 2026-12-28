import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1987-07-07 선고 87도1051 (변호사법위반)

원문: precedent-kr `형사/대법원/대법원_1987-07-07_87도1051.md` (sha256 `930de7a403ab0aad…`).
문장 대장: `docs/confisc48/ledger/87도1051.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C87Do1051

namespace I1

/-!
## 쟁점 87도1051-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s16] 원문: "설사 피고인이 이를 피해자에게 반환하였다 하더라도 그 추징을 면할 수 없는 것이다"

**미증명** (no_facts): 피해자에게 반환했다는 것은 가정("설사 … 하더라도")으로만 나오고, 받은 금품 자체를 돌려주었는지 같은 액수를 돌려주었는지도 말하지 않는다. 금품이 현존하는지, 추징액이 얼마인지도 없다. 규칙은 이 판결의 법리(attorney_returned)로 변호사법의 반환을 추징에서 빼지 않는다. 처음 규칙은 뇌물의 원물 반환 법리를 변호사법까지 넓혀 이 판결과 어긋났고, 읽은 뒤 고쳤다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m3] 원문: "변호사법 제82조" -/
  f1 : w.basis = .attorney116
  /-- [s9] 원문: "관계공무원에게 청탁한다는 명목으로 판시와 같은 금품을 교부받은 사실" -/
  f2 : w.link = some .fee
  /-- [s12] 원문: "피고인이 청탁명목으로 금품을 교부받은 이상" -/
  f3 : w.side = some .taker
  /-- [s13] 원문: "변호사법 제78조 제1호의 죄책을면할 수 없는 것이므로" -/
  f4 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .attorney116
    link := some .fee
    side := some .taker
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C87Do1051
