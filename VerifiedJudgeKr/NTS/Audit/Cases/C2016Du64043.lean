import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2017-04-13 선고 2016두64043 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2017-04-13_2016두64043.md` (sha256 `96b3e944955ca725…`).
문장 대장: `docs/nts81/ledger/2016두64043.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2016Du64043

namespace I1

/-!
## 쟁점 2016두64043-1 — 검증용(사후 검증)

법원의 결론: 주장된 사유로는 위법하지 않다
[s11] 원문: "위 법인세 통합조사가 금지되는 재조사에 해당하지 아니한다고 본 결론은 앞서 본 법리에 기초한 것으로서"

**미증명** (rule_gap): 다툼은 감사 중 30분~1시간의 설명이 '세무조사'인지다. 법리(s9)는 여러 사정의 종합판단이고, 대법원은 원심 이유 일부가 부적절하다면서 결론만 유지한다(s11). 어느 요건(직접 접촉·상당한 시일·검사·결정 목적)이 빠졌다는 판단이 없어 규칙의 요건을 부정할 전제를 고를 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s10] 원문: "원고 회계팀장과 세무자문 회계사는 피고 담당 공무원을 대신하여 감사담당 공무원에게" -/
  f1 : w.priorDirectContact = true
  /-- [s10] 원문: "2007 내지 2011 사업연도 법인세 통합조사" -/
  f2 : w.laterFormalAudit = true
  /-- [s10] 원문: "2007 내지 2011 사업연도 법인세" -/
  f3 : w.dispTax = .corp

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorDirectContact := true
    laterFormalAudit := true
    dispTax := .corp }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.NTS81.Cases.C2016Du64043
