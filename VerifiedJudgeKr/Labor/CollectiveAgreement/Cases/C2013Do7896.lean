import VerifiedJudgeKr.Labor.CollectiveAgreement.Rules

/-!
# 대법원 2017-07-11 선고 2013도7896 (근로기준법위반·노동조합및노동관계조정법위반)

원문: precedent-kr `형사/대법원/대법원_2017-07-11_2013도7896.md` (sha256 `d8e3b65bc61bab52…`).
문장 대장: `docs/cba32/ledger/2013도7896.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Labor.CollectiveAgreement.Cases.C2013Do7896

namespace I1

/-!
## 쟁점 2013도7896-1 — 검증용(사후 검증)

법원의 결론: 직장폐쇄가 정당하지 않다
[s28] 원문: "2007. 12. 28. 이후의 직장폐쇄는 공소외 회사에 유리한 방향으로 협상을 이끌기 위한 목적에서 비롯된 공격적 직장폐쇄로서 방어수단을 넘어선 것이고"

**미증명** (other): 순환: 2007. 12. 28. 이후의 직장폐쇄가 방어수단으로서 상당성을 잃고 공격적으로 변질되었는지(defensive = some false)와 복귀 의사가 진정한지(genuineReturn)가 피고인의 상고이유로 다툰 점이다. 또 법원은 2007. 11. 29. 이후 '불법적인 쟁의행위는 일어나지 않은 사실'만 인정하고(피켓시위·구호연호는 있었다) 쟁의행위를 중단했다고 하지 않아 strikeStopped를 옮기지 않았다. 쟁의행위 뒤의 직장폐쇄라는 점(StrikeFirst)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s33] 원문: "2007. 7. 20.부터 개시된 공소외 회사 지회의 쟁의행위" -/
  f1 : w.actionStart = some 20070720
  /-- [s28] 원문: "2007. 9. 21. 조합원들을 대상으로 직장폐쇄를 단행한" -/
  f2 : w.lockoutOn = some 20070921
  /-- [s28] 원문: "‘현장으로 복귀하여 근무하겠다.’는 내용인 조합원 56명의 자필 ‘근로의사표명서’를 첨부하여 공소외 회사에 발송한" -/
  f3 : w.returnDeclared = some true
  /-- [s28] 원문: "공소외 회사는 2008. 4. 7.에 이르러서야 직장폐쇄를 철회한" -/
  f4 : w.lockoutKept = some true

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : StrikeFirst w := by
  exact Or.inr ⟨_, _, hf.f1, hf.f2, by decide⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    actionStart := some 20070720
    lockoutOn := some 20070921
    returnDeclared := some true
    lockoutKept := some true }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Labor.CollectiveAgreement.Cases.C2013Do7896
