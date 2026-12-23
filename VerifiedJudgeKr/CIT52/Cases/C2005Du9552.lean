import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2007-11-29 선고 2005두9552 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2007-11-29_2005두9552.md` (sha256 `a1c9217fbd071c2c…`).
문장 대장: `docs/cit52/ledger/2005두9552.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2005Du9552

namespace I1

/-!
## 쟁점 2005두9552-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "제20조가 정한 부당행위계산에 해당한다 할 것이고"

**미증명** (no_facts): 유형(그 밖의 이익 분여)과 경제적 합리성 결여를 따로 말하는 구절이 없다. 법원은 '조세의 부담을 부당히 감소시킨 것으로 … 부당행위계산에 해당한다'는 결론만 적었고, 이를 benefitConferred와 ¬rational로 나누어 전제로 받으면 결론을 되풀이하는 순환이 된다. 공제하지 않은 위약금·사용이익의 금액도 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 ‘구 법인세법’이라고 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s12] 원문: "원고가 위 매매계약을 해제하고도 위약금 및 차임상당 사용이익을 공제하지 아니하고 매매대금을 반환하였음" -/
  f3 : w.form = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고와 특수관계에 있는 소외 1 주식회사" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2005두9552-2 — 보정용

법원의 결론: 부인하지 않는다
[s14] 원문: "원고가 위 매매계약을 해제하였다는 사정만으로 그러한 행위가 구 법인세법 제20조 소정의 부당행위계산에 해당한다고 볼 수 없다 할 것이니"

**미증명** (rule_gap): 법원은 '채무불이행이 있으면 상대방은 이행을 구하거나 계약을 해제할 수 있고 이는 특수관계자 사이에서도 같다'는 법리로 결론을 냈는데, 규칙에는 이 법리가 없다. 규칙으로 ¬Denied를 끌어내려면 경제적 합리성이 있다거나 이익 분여가 없다는 판단이 필요한데 그런 구절이 판결문에 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s12] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것, 이하 ‘구 법인세법’이라고 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s14] 원문: "소외 1 주식회사의 채무불이행으로 인하여 원고가 산본 스포렉스 등에 관한 매매계약을 해제한" -/
  f3 : w.form = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "원고와 특수관계에 있는 소외 1 주식회사" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2005Du9552
