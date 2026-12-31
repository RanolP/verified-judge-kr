import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-02-08 선고 2005두5611 (종합소득세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-02-08_2005두5611.md` (sha256 `a7d98e147574b945…`).
문장 대장: `docs/cit52/ledger/2005두5611.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du5611

namespace I1

/-!
## 쟁점 2005두5611-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s22] 원문: "제6호에 준하는 행위 또는 계산’이거나 ‘그 외에 법인의 이익을 분여하였다고 인정되는 경우’에 해당한다고 할 수 없다"

**미증명** (rule_gap): 규칙은 채권 미회수(Form.nonCollection)의 유형 요건을 claimHeld ∧ Below w(약정 이자율이 시가 이자율보다 낮음)로만 본다. 법원은 회수를 고의로 해태하여 채권을 사실상 포기·면제한 것이 아니어서 이익 분여가 없다는 이유로 제9호 해당을 부정했는데, 이 이유(¬ benefitConferred)로는 규칙의 nonCollection 요건을 부정할 수 없다. 약정 이자율과 시가 이자율의 수치도 판결문에 없다('금융기관에서 적용되는 가장 높은 이율'이라고만 적혀 있다). 결론 문장(제9호 불해당)을 ¬ TypeMet w로 그대로 받아 증명하면 순환이라 하지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "구 법인세법 시행령(2001. 12. 31. 대통령령 제17457호로 개정되기 전의 것) 제88조 제1항" -/
  f2 : w.decreeBefore = some 17457
  /-- [s20] 원문: "이 사건 대여금채권을 회수하지 않은 행위" -/
  f3 : w.form = .nonCollection

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s20] 원문: "두양산업이 원고와의 특수관계가 소멸할 때까지" -/
  a1 : Related w
  /-- [s19] 원문: "그 금액 상당액의 이익을 원고에게 분여함으로써 조세부담을 회피한 것으로 볼 수는 없고" -/
  a2 : ¬ w.benefitConferred

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 17457
    form := .nonCollection
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

end VJK.CIT52.Cases.C2005Du5611
