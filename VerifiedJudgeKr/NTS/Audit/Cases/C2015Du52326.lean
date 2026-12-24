import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2016-04-15 선고 2015두52326 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2016-04-15_2015두52326.md` (sha256 `4c8abcbcc324204d…`).
문장 대장: `docs/nts81/ledger/2015두52326.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2015Du52326

namespace I2

/-!
## 쟁점 2015두52326-2 — 검증용(사후 검증)

법원의 결론: 그 처분(조사결정)은 위법하다
[s23] 원문: "그 과세처분은 위법하다고 보아야 할 것이다"

**미증명** (no_facts): 다툼(감사원 처분지시가 예외 사유인지)은 규칙 NoticeExcuse에 옮겼다. 빠진 사실: (1) 과세예고통지를 하지 않았다는 인정사실(s16·s25는 '하지 않았더라도'라는 가정 표현뿐이다), (2) 통지 대상임을 정할 납세고지 세액(2012. 8. 10. 당시 300만 원 이상).
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [s16] 원문: "2012. 8. 10. 원고에게" -/
  f1 : w.dispDate = some 20120810
  /-- [s16] 원문: "법인세를 부과하는 이 사건 처분" -/
  f2 : w.disposition = .assessment
  /-- [s16] 원문: "2007 내지 2010 사업연도 법인세" -/
  f3 : w.dispTax = .corp
  /-- [s16] 원문: "감사원의 감사결과 시정요구에 따르기 위해" -/
  f4 : w.noticeRaised = some [.auditBoardDirective]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    dispDate := some 20120810
    disposition := .assessment
    dispTax := .corp
    noticeRaised := some [.auditBoardDirective] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.NTS81.Cases.C2015Du52326
