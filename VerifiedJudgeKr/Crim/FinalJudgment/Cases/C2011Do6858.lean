import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2012-06-14 선고 2011도6858 (공무집행 방해)

원문: precedent-kr `형사/대법원/대법원_2012-06-14_2011도6858.md` (sha256 `11262527a1aa984e…`).
문장 대장: `docs/jeop326/ledger/2011도6858.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2011Do6858

namespace I1

/-!
## 쟁점 2011도6858-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s29] 원문: "이는 피고인을 공무집행방해죄로 처벌하는 데에 영향을 미칠 수 없는 것이어서 이중처벌이라고 할 수 없다"

이 판결이 스스로 세운 법리로 증명함: penalty_after
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s22] 원문: "피고인에 대해 금액: 오만 원, 범칙내용: 음주소란" -/
  f1 : w.prior = some .minorNotice
  /-- [s23] 원문: "기재한 범칙금 납부통고서를 발부한 다음" -/
  f2 : w.noticeIssued = some true
  /-- [s27] 원문: "피고인은 2010. 2. 5. 범칙금을 납부한 사실을 알 수 있다" -/
  f3 : w.noticePaid = some true
  /-- [s23] 원문: "범칙금 납부통고서를 발부한 다음 집으로 돌아가도록 조치한 사실, 이후 피고인은 경위" -/
  f4 : w.act = some (.stated false)

theorem holding (w : World) (hf : Findings w) : ¬ FinalBar w := by
  exact not_finalBar_of_after w (by simp [AfterCutoff, AfterCutoffOf, hf.f4]) (by simp [hf.f1])

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .minorNotice
    noticeIssued := some true
    noticePaid := some true
    act := some (.stated false)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2011Do6858
