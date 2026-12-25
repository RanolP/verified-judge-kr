import VerifiedJudgeKr.NTS.Audit.Rules

/-!
# 대법원 2012-11-29 선고 2010두19294 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2012-11-29_2010두19294.md` (sha256 `e0721502e04a8c41…`).
문장 대장: `docs/nts81/ledger/2010두19294.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.NTS81.Cases.C2010Du19294

namespace I2

/-!
## 쟁점 2010두19294-2 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s29] 원문: "2001 사업연도에 대한 제2차 세무조사는 예외적으로 허용되는 재조사에 해당한다고 할 것이다"

**미증명** (rule_gap): 다툼은 2001 사업연도 재조사에 '명백한 자료'가 있었는지다. 근거 사실(s28: 교환청구권 행사 확인, 같은 구조의 서울도시가스 과세)은 있으나 이를 '명백한 자료'로 이끄는 일반 규칙이 없고, s29의 판단은 예외 해당 자체라 전제로 받으면 순환이다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "1999 사업연도 법인제세 통합조사" -/
  f1 : w.priorFormalAudit = true
  /-- [s24] 원문: "비롯한 몇 가지 문제를 조사하였으나" -/
  f2 : w.priorCollected = some true
  /-- [s24] 원문: "2001 사업연도 법인세와 관련하여서도 이 사건 교환사채 인수경위 등을 비롯한 몇 가지 문제를 조사하였으나" -/
  f3 : (Tax.corp, 2001) ∈ w.priorScope
  /-- [s24] 원문: "2005. 10. 27.부터 2006. 3. 17.까지" -/
  f4 : ∃ d, w.auditStart = some d ∧ 20051027 ≤ d
  /-- [s24] 원문: "2001 사업연도 내지 2004 사업연도 법인세와 관련하여서도 세무조사를 한 다음" -/
  f5 : (Tax.corp, 2001) ∈ w.laterScope
  /-- [s24] 원문: "법인세와 관련하여서도 세무조사를 한 다음" -/
  f6 : w.laterFormalAudit = true
  /-- [s25] 원문: "‘조세탈루의 혐의를 인정할 만한 명백한 자료가 있는 경우’로 볼 수 없으므로" -/
  f7 : w.reauditRaised = some [.clearMaterial]

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    priorFormalAudit := true
    priorCollected := some true
    auditStart := some 20051027
    laterFormalAudit := true
    reauditRaised := some [.clearMaterial]
    priorScope := [(.corp, 2001)]
    laterScope := [(.corp, 2001)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2010두19294-3 — 보정용

법원의 결론: 주장된 사유로는 위법하지 않다
[s31] 원문: "2002 사업연도 내지 2004 사업연도에 대한 세무조사 역시 위법하게 된다고 볼 수도 없으므로"

**미증명** (no_facts): 2심 a90은 제1차 조사가 1997~2001 사업연도를 다뤘다고 하나, 2002~2004 부분을 가르려면 제2차 조사를 그 부분만의 조사로 나누어 모형화하고 a90의 범위를 빠짐없는 목록으로 읽어야 한다. 중첩이 2001 사업연도뿐이라는 문장(a104)은 파기된 결론 안에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s24] 원문: "2005. 10. 27.부터 2006. 3. 17.까지" -/
  f1 : ∃ d, w.auditStart = some d ∧ 20051027 ≤ d
  /-- [s24] 원문: "법인세와 관련하여서도 세무조사를 한 다음" -/
  f2 : w.laterFormalAudit = true
  /-- [s24] 원문: "2001 사업연도 내지 2004 사업연도 법인세" -/
  f3 : (Tax.corp, 2002) ∈ w.laterScope
  /-- [s24] 원문: "2001 사업연도 내지 2004 사업연도 법인세" -/
  f4 : (Tax.corp, 2003) ∈ w.laterScope
  /-- [s24] 원문: "2001 사업연도 내지 2004 사업연도 법인세" -/
  f5 : (Tax.corp, 2004) ∈ w.laterScope

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    auditStart := some 20051027
    laterFormalAudit := true
    laterScope := [(.corp, 2002), (.corp, 2003), (.corp, 2004)] }

theorem consistent : Findings model := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.NTS81.Cases.C2010Du19294
