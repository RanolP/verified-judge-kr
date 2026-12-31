import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2022-11-30 선고 2022도10024 (폭력행위등처벌에관한법률위반(상습특수폭행)·폭력행위등처벌에관한법률위반(상습특수재물손괴등)·업무방해·특정범죄가중처벌등에관한법률위반(운전자폭행등)·폭력행위등처벌에관한법률위반(상습폭행))

원문: precedent-kr `형사/대법원/대법원_2022-11-30_2022도10024.md` (sha256 `7e6d189c1fa14f6e…`).
문장 대장: `docs/jeop326/ledger/2022도10024.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2022Do10024

namespace I1

/-!
## 쟁점 2022도10024-1 — 보정용

법원의 결론: 다툰 공소기각 사유가 없다
[s16] 원문: "이러한 원심의 판단에는 범칙행위의 동일성에 관한 법리를 오해하여 판결에 영향을 미친 잘못이 있다."

이 판결이 스스로 세운 법리로 증명함: penalty_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "범칙금 납부 통고서를 발부한" -/
  f1 : w.prior = some .minorNotice
  /-- [s14] 원문: "피고인이 위 음주소란행위로 범칙금의 통고처분을 받은" -/
  f2 : w.noticeIssued = some true
  /-- [s13] 원문: "범칙금 납부 통고서를 발부한 다음 집으로 돌아가도록 조치한 사실, 피고인은 ○○ 식당으로 다시 돌아가 2021. 9. 2. 17:02경부터 17:10경까지" -/
  f3 : w.act = some (.stated false)

theorem holding (w : World) (hf : Findings w) : ¬ NoticeBar w := by
  exact not_noticeBar_of_after w (by simp [AfterCutoff, AfterCutoffOf, hf.f3])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .minorNotice
    noticeIssued := some true
    act := some (.stated false)
    coherent := by simp [World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2022Do10024
