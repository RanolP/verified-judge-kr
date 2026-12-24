import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2017-04-27 선고 2014두6562 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-27_2014두6562.md` (sha256 `1f45b9e1e6309afb…`).
문장 대장: `docs/nts81/ledger/2014두6562.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2014Du6562

namespace I1

/-!
## 쟁점 2014두6562-1 — 검증용(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s27] 원문: "제2차 세무조사가 위법한지 여부를 판단하였어야 했다"

**미증명** (court_undetermined): 법원은 하나의 원인(2005. 11. 8. 이사회결의)에 해당해 예외일 '여지가 있다'고만 하고(s25), 구체적 자료에 의해 조사를 개시했는지 심리하라며 파기환송했다(s27). 규칙의 concreteAtStart가 확정되지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s18] 원문: "법인세를 각 증액경정" -/
  f1 : w.dispTax = .corp
  /-- [s15] 원문: "법인사업자통합조사" -/
  f2 : w.priorFormalAudit = true
  /-- [s16] 원문: "2003 내지 2007 사업연도 법인세 항목이 적출된" -/
  f3 : (Tax.corp, 2006) ∈ w.priorScope
  /-- [s17] 원문: "2011. 11. 8. 원고에 대한 2007 내지 2010 사업연도 법인제세 통합조사를 개시" -/
  f4 : ∃ d, w.auditStart = some d ∧ 20111108 ≤ d
  /-- [s17] 원문: "법인제세 통합조사를 개시한" -/
  f5 : w.laterFormalAudit = true
  /-- [s17] 원문: "2006 사업연도 법인제세 부분조사를 개시하였다" -/
  f6 : (Tax.corp, 2006) ∈ w.laterScope
  /-- [s18] 원문: "그 조사결과에 따른 내용을 반영하여" -/
  f7 : w.basedOnAudit = true
  /-- [s20] 원문: "재조사의 예외적 허용사유가 있다는 피고의 주장" -/
  f8 : w.reauditRaised = some [.multiPeriod]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispTax := .corp
    priorFormalAudit := true
    auditStart := some 20111108
    laterFormalAudit := true
    basedOnAudit := true
    reauditRaised := some [.multiPeriod]
    priorScope := [(.corp, 2006)]
    laterScope := [(.corp, 2006)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2014Du6562
