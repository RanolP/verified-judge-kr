import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2021-06-30 선고 2018도14261 (자본시장과금융투자업에관한법률위반)

원문: precedent-kr `형사/대법원/대법원_2021-06-30_2018도14261.md` (sha256 `f074667d138cdb35…`).
문장 대장: `docs/jeop326/ledger/2018도14261.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2018Do14261

namespace I1

/-!
## 쟁점 2018도14261-1 — 검증용(사후 검증)

법원의 결론: 다툰 공소기각 사유가 없다
[s12] 원문: "형사소송법상 법인의 당사자능력에 관한 법리를 오해하거나 형사소송법 제328조 제1항 제2호를 위반한 잘못이 없다"

이 판결이 스스로 세운 법리로 증명함: corp_liquidation
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "이 사건 약식명령 이전에 피고인 회사에 대한 청산종결 등기가 되었더라도" -/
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

end VJK.Crim.FinalJudgment.Cases.C2018Do14261
