import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2023-12-07 선고 2022두45968 (법인세부과처분등취소청구)

원문: precedent-kr `세무/대법원/대법원_2023-12-07_2022두45968.md` (sha256 `a6b69f000957d421…`).
문장 대장: `docs/nts81/ledger/2022두45968.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2022Du45968

namespace I1

/-!
## 쟁점 2022두45968-1 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s22] 원문: "고발 또는 통고처분의 대상이 된 조세범칙행위와 동일성이 인정되지 않는 부분에 대해서는 이 사건 예외조항에 따른 과세전적부심사의 예외사유가 존재하지 않는다고 봄이 타당하다"

**미증명** (no_facts): 빠진 사실: 이 사건 부과처분의 어느 항목이 통고처분의 범칙행위와 동일성이 없는지(sameAccusedAct의 부정). 1심 b18의 특정(일반과소신고가산세 부분)은 원고 주장이고, 하급심의 판단은 파기되어 비동일 부분을 인정한 문장이 없다. s21·s33은 원심이 통고처분 대상이 아닌 부분에 대해서도 예외를 인정했다고 하여 그런 부분이 있다는 것은 적는다. 그러나 그 부분만으로 세계를 잡고 sameAccusedAct를 부정하면, 동일성 요건의 근거가 이 판결의 법리(s22)라 답을 정해 놓고 증명하는 것이 된다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (16개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "2016. 4. 21.부터" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20160421 ≤ d
  /-- [s10] 원문: "법인제세 통합조사" -/
  f2 : w.laterFormalAudit = true
  /-- [s13] 원문: "2016. 10. 4." -/
  f3 : w.dispDate = some 20161004
  /-- [s13] 원문: "30일이 지나기 전인" -/
  f4 : w.reviewStage = some .beforeClaimDeadline
  /-- [s13] 원문: "법인세(가산세 포함)를 증액경정·고지" -/
  f5 : w.dispTax = .corp
  /-- [s13] 원문: "2011 내지 2015 사업연도 귀속 법인세" -/
  f6 : 2011 ∈ w.dispPeriods
  /-- [s13] 원문: "2011 내지 2015 사업연도 귀속 법인세" -/
  f7 : 2012 ∈ w.dispPeriods
  /-- [s13] 원문: "2011 내지 2015 사업연도 귀속 법인세" -/
  f8 : 2013 ∈ w.dispPeriods
  /-- [s13] 원문: "2011 내지 2015 사업연도 귀속 법인세" -/
  f9 : 2014 ∈ w.dispPeriods
  /-- [s13] 원문: "2011 내지 2015 사업연도 귀속 법인세" -/
  f10 : 2015 ∈ w.dispPeriods
  /-- [s14] 원문: "2011 내지 2015 사업연도에 가공의 공사원가를 계상하고 해외공사 수입금액을 누락하여 원고의 법인세를 포탈한 행위" -/
  f11 : (Tax.corp, 2011) ∈ w.accusedScope
  /-- [s14] 원문: "2011 내지 2015 사업연도에 가공의 공사원가를 계상하고 해외공사 수입금액을 누락하여 원고의 법인세를 포탈한 행위" -/
  f12 : (Tax.corp, 2012) ∈ w.accusedScope
  /-- [s14] 원문: "2011 내지 2015 사업연도에 가공의 공사원가를 계상하고 해외공사 수입금액을 누락하여 원고의 법인세를 포탈한 행위" -/
  f13 : (Tax.corp, 2013) ∈ w.accusedScope
  /-- [s14] 원문: "2011 내지 2015 사업연도에 가공의 공사원가를 계상하고 해외공사 수입금액을 누락하여 원고의 법인세를 포탈한 행위" -/
  f14 : (Tax.corp, 2014) ∈ w.accusedScope
  /-- [s14] 원문: "2011 내지 2015 사업연도에 가공의 공사원가를 계상하고 해외공사 수입금액을 누락하여 원고의 법인세를 포탈한 행위" -/
  f15 : (Tax.corp, 2015) ∈ w.accusedScope
  /-- [s21] 원문: "이 사건 예외조항에 따라 과세전적부심사를 거치지 않고 곧바로 과세처분을 할 수 있다" -/
  f16 : w.waitRaised = some [.criminal]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditStart := some 20160421
    laterFormalAudit := true
    dispDate := some 20161004
    reviewStage := some .beforeClaimDeadline
    dispTax := .corp
    waitRaised := some [.criminal]
    dispPeriods := [2011, 2012, 2013, 2014, 2015]
    accusedScope := [(.corp, 2011), (.corp, 2012), (.corp, 2013), (.corp, 2014), (.corp, 2015)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2022Du45968
