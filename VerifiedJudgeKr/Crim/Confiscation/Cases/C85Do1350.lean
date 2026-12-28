import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1985-09-10 선고 85도1350 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1985-09-10_85도1350.md` (sha256 `f2a43920563c5890…`).
문장 대장: `docs/confisc48/ledger/85도1350.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C85Do1350

namespace I1

/-!
## 쟁점 85도1350-1 — 검증용(사후 검증)

법원의 결론: 이 피고인에게 이 몫의 몰수·추징을 할 수 있다(필요적이면 해야 한다)
[s10] 원문: "원심이 피고인에게 추징을 명한것은 정당하고"

**미증명** (no_facts): 받은 돈을 예금하고 같은 액수를 돌려주었다는 말은 "수뢰자가 … 반환하였다 하더라도"라는 일반 법리로만 나온다(s10). 피고인이 실제로 예금·반환했다는 인정, 받은 것이 무엇이고 얼마인지의 인정이 없다. 그래서 asset, state, flow, quantifiable의 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "형법 제134조" -/
  f1 : w.basis = .bribe134
  /-- [s9] 원문: "피고인의 소위가 뇌물수수죄에 해당함이 명백하므로" -/
  f2 : w.link = some .bribeTaken
  /-- [s9] 원문: "피고인의 소위가 뇌물수수죄에 해당함이 명백하므로" -/
  f3 : w.side = some .taker
  /-- [s9] 원문: "뇌물수수죄에 해당함이 명백하므로 같은 취지의 원심판단은 정당하고" -/
  f4 : w.crimeFact = some .convicted

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    basis := .bribe134
    link := some .bribeTaken
    side := some .taker
    crimeFact := some .convicted }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C85Do1350
