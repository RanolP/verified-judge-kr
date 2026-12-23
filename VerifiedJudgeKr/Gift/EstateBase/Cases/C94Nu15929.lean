import VerifiedJudgeKr.Gift.EstateBase.Rules

/-!
# 대법원 1995-05-12 선고 94누15929 (상속세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1995-05-12_94누15929.md` (sha256 `9ff2844ae5f5cfa6…`).
문장 대장: `docs/inh13/ledger/94누15929.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.Gift.EstateBase.Cases.C94Nu15929

namespace I1

/-!
## 쟁점 94누15929-1 — hold-out(사후 검증)

법원의 결론: 결론을 내지 않았다(심리 미진 등으로 파기환송)
[s15] 원문: "석명의무를 다하지 아니하여 심리를 제대로 다하지 아니한 위법을 저지른 것이라고 아니할 수 없으며"

**미증명** (court_undetermined): 대법원은 기준 해당과 47,000,000원의 용도 불명에 관한 원심 판단을 수긍하면서도, 원고들이 오해로 그 용도를 입증하지 않은 것이 명백한데 원심이 입증을 촉구하지 않았다는 이유로 파기환송했다(s14·s15). 산입 여부는 환송 후 용도 입증에 달려 있어 결론을 내지 않았다. 그와 별개로, 인출 뒤 같은 계좌에 예입된 금액을 말하는 구절이 없어 규칙의 Net1(인출액 − 예입액)을 계산할 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 상속세법(1990.12.31. 법률 제4283호로 개정되기 전의 것) 제7조의2 제1항" -/
  f1 : w.lawBefore = some 4283
  /-- [s10] 원문: "소외 2가 1990.10.17. 사망하여" -/
  f2 : w.death = some 19901017
  /-- [s12] 원문: "위 신한은행 예금구좌에서 합계 금 113,600,000원을 인출한 행위" -/
  f3 : w.source = .withdrawal
  /-- [s12] 원문: "위 망인의 상속개시일 전 1년 이내에 위 신한은행 예금구좌에서 합계 금 113,600,000원을 인출한 행위" -/
  f4 : w.amt1y = some 113600000
  /-- [s12] 원문: "위 망인의 상속개시일 전 1년 이내에 위 신한은행 예금구좌에서 합계 금 113,600,000원을 인출한 행위" -/
  f5 : w.actTiming = .within 1

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "그 용도가 객관적으로 명백하지 않은 경우에 해당한다고 한 원심의 사실인정 및 판단은 모두 수긍이 되며" -/
  a1 : w.usageUnclear
  /-- [s13] 원문: "그 용도가 객관적으로 명백하지 아니한 금 47,000,000원" -/
  a2 : w.unexplained 47000000

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Old0 w ∧ ActWithin w w.actTiming 1 ∧ w.usageUnclear ∧ w.unexplained 47000000 := by
  refine ⟨by simp [Old0, verIn, hf.f1], by simp [ActWithin, hf.f5], ha.a1, ha.a2⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 4283
    death := some 19901017
    source := .withdrawal
    amt1y := some 113600000
    actTiming := .within 1
    usageUnclear := True
    unexplained := fun u => u = 47000000 }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.Gift.EstateBase.Cases.C94Nu15929
