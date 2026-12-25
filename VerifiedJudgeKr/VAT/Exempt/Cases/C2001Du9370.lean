import VerifiedJudgeKr.VAT.Exempt.Rules

/-!
# 대법원 2002-09-04 선고 2001두9370 (부가가치세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-04_2001두9370.md` (sha256 `9de1b863c4af66bd…`).
문장 대장: `docs/vat26/ledger/2001두9370.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.VAT.Exempt.Cases.C2001Du9370

namespace I1

/-!
## 쟁점 2001두9370-1 — 보정용

법원의 결론: 면세 대상이 아니다
[s9] 원문: "원고는 같은법시행령 제33조 제2항의 면세대상에도 해당하지 않는다"

**미증명** (no_facts): 빠진 사실: 공급일. 대통령령 제17460호(2002. 1. 1. 이후 제공이 개시되는 분)부터 보험회사에 제공하는 보험조사용역은 보험업에 들어, 제공 개시나 공급이 그 전이라는 문장이 있어야 본래의 금융·보험업이 아니라고 할 수 있다. 판결문 본문에는 과세기간이 없고 참조조문 표시(meta)만 1998. 12. 개정 전 법령을 가리킨다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "'보험업'의 관련 업무에 불과한 조사업무를 주된 사업으로 하는 원고" -/
  f1 : w.activity = .insuranceInvestigation
  /-- [s9] 원문: "원고는 '보험업'의 부수적인 용역에 불과한 보험조사용역을 주된 사업으로 하고 있고" -/
  f2 : w.suppliesMain = false

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) : (¬ ∃ d, StartDate w = some d ∧ 20020101 ≤ d) → ¬ CoreFinance w ∧ ¬ Incidental w := by
  intro h
  simp [CoreFinance, Incidental, hf.f1, hf.f2, h]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    activity := .insuranceInvestigation }

theorem consistent : Findings model := by
  refine ⟨?_, ?_⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.VAT.Exempt.Cases.C2001Du9370
