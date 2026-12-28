import VerifiedJudgeKr.Crim.FinalJudgment.Rules

/-!
# 대법원 2019-07-25 선고 2016도756 (특정범죄가중처벌등에관한법률위반(절도)(인정된죄명:상습절도))

원문: precedent-kr `형사/대법원/대법원_2019-07-25_2016도756.md` (sha256 `979fe611d417a450…`).
문장 대장: `docs/jeop326/ledger/2016도756.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Crim.FinalJudgment.Cases.C2016Do756

namespace I1

/-!
## 쟁점 2016도756-1 — 검증용(사후 검증)

법원의 결론: 다툰 면소 사유가 없다(확정판결의 효력이 미치지 않는다 등)
[s15] 원문: "이 사건 후행범죄에 대한 확정판결의 기판력은 이 사건 범죄에 미치지 않는다"

**미증명** (no_facts): 법원은 "동일한 습벽에 기한 범행이라 하더라도"(s15)라고 가정하고 관계를 인정하지 않았다. 관계를 모르면 규칙은 결론을 내지 않는다. separate로 받으면 순환이다. 상습범의 포괄일죄라고 가정한 경우의 결론만 부분 증명한다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [s13] 원문: "상습절도죄로 징역 1년 2개월을 선고받아" -/
  f1 : w.prior = some .judgment
  /-- [s13] 원문: "2015. 5. 23. 그 판결이 확정되었다" -/
  f2 : w.priorFinal = some true
  /-- [s13] 원문: "피고인은 2015. 5. 15. 서울중앙지방법원에서" -/
  f3 : w.ref = some (.factRuling 20150515)
  /-- [s13] 원문: "상습절도죄로 징역 1년 2개월을 선고받아" -/
  f4 : w.convictedAsHabitual = some true
  /-- [s12] 원문: "2012. 11. 10.과 2013. 3. 16. 2회에 걸쳐" -/
  f5 : w.act = some (.dates 20121110 20130316)
  /-- [s12] 원문: "2013. 5. 17. 그 판결이 확정되었다(이하 ‘이 사건 재심대상판결’이라 한다)" -/
  f6 : w.splitByOther = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : w.relation = some .habitual → ¬ FinalBar w := by
  intro hr
  simp [FinalBar, Covered, Split, hf.f1, hf.f6, hr]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    splitByOther := some true
    prior := some .judgment
    priorFinal := some true
    ref := some (.factRuling 20150515)
    convictedAsHabitual := some true
    act := some (.dates 20121110 20130316)
    coherent := by simp [AfterCutoffOf, afterRef, cutoff, World.base] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Crim.FinalJudgment.Cases.C2016Do756
