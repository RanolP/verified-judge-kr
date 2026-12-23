import VerifiedJudgeKr.PIT.Basis.Rules

/-!
# 대법원 1997-04-22 선고 96누631 (양도소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1997-04-22_96누631.md` (sha256 `49367e6fd3afc0ba…`).
문장 대장: `docs/pit96/ledger/96누631.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.PIT.Basis.Cases.C96Nu631

namespace I1

/-!
## 쟁점 96누631-1 — hold-out(사후 검증)

법원의 결론: 과세관청이 쓴 기준(실지거래가액 또는 기준시가)을 받아들였다
[s8] 원문: "이와 같은 원심판결에는 소득세법상의 양도차익의 산정에 관한 법리를 오해하여 판결 결과에 영향을 미친 위법이 있다 할 것이다"

**미증명** (no_facts): Lawful w는 과세관청이 쓴 기준(w.assessed)에 따라 갈리는데 판결문에 피고가 기준시가로 과세했다는 구절이 없다(원심이 실지거래가액 적용을 명했다는 데서 미루어 짐작할 수 있을 뿐이다). 약한 목표 ¬ FilingGround w는 판단 전제 a1(제3호 요건 미비)을 거의 그대로 되풀이하는 것이어서 증명으로 세지 않았다. 법원의 실제 결론(제3호 요건을 못 갖춘 납세자는 제2호 (다)목을 내세워 실지거래가액 산정을 구할 수 없다)은 Lawful 정의에 들어 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 소득세법(1993. 12. 31. 법률 제4661호로 개정되기 전의 것) 제23조 제4항" -/
  f1 : w.lawBefore = some 4661
  /-- [m1] 원문: "구 소득세법시행령(1993. 12. 31. 대통령령 제14083호로 개정되기 전의 것) 제170조 제4항" -/
  f2 : w.decreeBefore = some 14083
  /-- [s8] 원문: "원고의 이 사건 토지의 양도" -/
  f3 : w.asset = .realty
  /-- [판결문 전체] 해당 표기가 없다. -/
  f4 : w.assessDate = none

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s8] 원문: "원고는 위 제3호 소정의 요건을 갖추지 못한 사실을 확정하고서도" -/
  a1 : ¬ (w.docsByFinalDeadline = true ∧ w.filingConfirmed)

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4661
    decreeBefore := some 14083 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.PIT.Basis.Cases.C96Nu631
