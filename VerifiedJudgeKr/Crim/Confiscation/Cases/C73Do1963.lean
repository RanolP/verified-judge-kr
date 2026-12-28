import VerifiedJudgeKr.Crim.Confiscation.Rules

/-!
# 대법원 1975-04-22 선고 73도1963 (뇌물수수)

원문: precedent-kr `형사/대법원/대법원_1975-04-22_73도1963.md` (sha256 `e396afe21a0b4c22…`).
문장 대장: `docs/confisc48/ledger/73도1963.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.Confiscation.Cases.C73Do1963

namespace I1

/-!
## 쟁점 73도1963-1 — 보정용

법원의 결론: 명한 추징액이 틀렸다
[s10] 원문: "원심의 위와 같은 공동추징의 처사는 위법하다고 아니할 수 없고"

**미증명** (vocab_gap): 위법한 것은 피고인들 전원에게 222,000원을 공동으로 추징한 방식이다(s8-s10). World는 피고인 한 사람에게 명한 금액(ordered)만 담아 공동추징을 옮길 수 없다. 수수한 피고인의 수, 각자의 몫을 알 수 있는지, 받은 금액 전체의 인정도 없고, 근거 조항을 말하는 구절도 없다(참조조문도 없다).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s8] 원문: "피고인들이 공모하여 뇌물수수한 행위" -/
  f1 : w.link = some .bribeTaken
  /-- [s8] 원문: "피고인들이 공모하여 뇌물수수한 행위" -/
  f2 : w.side = some .taker

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    link := some .bribeTaken
    side := some .taker }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.Confiscation.Cases.C73Do1963
