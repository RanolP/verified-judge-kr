import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 1986-10-28 선고 84도693 (특정범죄가중처벌등에관한법률위반,기부금품모집금지법위반)

원문: precedent-kr `형사/대법원/대법원_1986-10-28_84도693.md` (sha256 `480abb5e4da5d0a2…`).
문장 대장: `docs/jeop326/ledger/84도693.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C84Do693

namespace I1

/-!
## 쟁점 84도693-1 — 보정용

법원의 결론: 다툰 공소기각 사유가 없다
[s26] 원문: "형사소송법상법인의 당사자능력도 그대로 존속한다고 해석함이 상당하다 할 것이므로"

이 판결이 스스로 세운 법리로 증명함: corp_liquidation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s26] 원문: "그 피고사건의 법원공판계속 중에 비록 피고인법인의 청산결료의 등기가 경료되었다고 하더라도" -/
  f1 : w.corp = some .liquidationRegistered

theorem holding (w : World) (hf : Findings w) : ¬ CorpGone w := by
  simp [CorpGone, hf.f1]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    corp := some .liquidationRegistered }

theorem consistent : Findings model := by
  refine ⟨?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C84Do693
