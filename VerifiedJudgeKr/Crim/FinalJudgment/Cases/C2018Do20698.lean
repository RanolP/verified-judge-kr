import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2019-06-20 선고 2018도20698 (특정범죄가중처벌등에관한법률위반(절도)·여신전문금융업법위반[재심판결에 관한 기판력의 범위, 재심판결을 확정판결로 하여 후단 경합범이 성립할 수 있는지 문제된 사건])

원문: precedent-kr `형사/대법원/대법원_2019-06-20_2018도20698.md` (sha256 `8cffb7cc30e96693…`).
문장 대장: `docs/jeop326/ledger/2018도20698.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2018Do20698

namespace I1

/-!
## 쟁점 2018도20698-1 — 보정용

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s64] 원문: "이 사건 제1재심판결의 기판력이 이 사건 공소사실 중 2016. 10. 3.자 각 절도 범죄에 미치지 않는다"

이 판결이 스스로 세운 법리로 증명함: retrial_cutoff
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s15] 원문: "위 재심판결이 확정되었다(이하 ‘이 사건 제1재심판결’이라 한다)" -/
  f1 : w.prior = some .retrial
  /-- [s15] 원문: "2016. 12. 30. 위 재심판결이 확정되었다" -/
  f2 : w.priorFinal = some true
  /-- [s14] 원문: "2003. 10. 13. 부산지방법원에서 특정범죄 가중처벌 등에 관한 법률(이하 ‘특정범죄가중법’이라 한다) 위반(절도)죄 등으로 징역 2년을 선고받았고 2003. 12. 13. 그 판결이 확정되었다" -/
  f3 : w.ref = some (.originalRuling 20031013)
  /-- [s63] 원문: "이 사건 공소사실 중 2016. 10. 3.자 각 절도 범죄" -/
  f4 : w.act = some (.dates 20161003 20161003)
  /-- [s15] 원문: "상습절도로 공소장이 변경된 다음 징역 2년을 선고받고" -/
  f5 : w.convictedAsHabitual = some true

theorem holding (w : World) (hf : Findings w) : ¬ FinalBar w := by
  exact not_finalBar_of_after w (by simp [AfterCutoff, AfterCutoffOf, afterRef, cutoff, hf.f1, hf.f3, hf.f4]) fun _ => hf.f5

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    prior := some .retrial
    priorFinal := some true
    ref := some (.originalRuling 20031013)
    act := some (.dates 20161003 20161003)
    convictedAsHabitual := some true
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2018Do20698
