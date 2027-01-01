import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2015-09-10 선고 2013두6206 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2015-09-10_2013두6206.md` (sha256 `e66991b0e5abaa46…`).
문장 대장: `docs/cit52/ledger/2013두6206.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2013Du6206

namespace I1

/-!
## 쟁점 2013두6206-1 — 검증용(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s11] 원문: "구 법인세법 시행령 제88조 제1항 제1호 또는 이에 준하는 행위에 관한 제9호에서 정하는 부당행위계산부인의 대상에 해당하지 아니한다"

**미증명** (no_facts): 규칙상 1999년 이후 신주 고가인수는 특수관계인인 다른 주주에게 분여한 이익이 없어야 유형에서 빠지는데(¬ w.benefitToRelated), 판결문에 그 점을 말하는 구절이 없다. 법원은 제1호·제9호(준용)를 적용할 수 없다는 법리만으로 결론을 냈고 경제적 합리성도 판단하지 않았다. 같은 판결의 쟁점 2에서 같은 신주인수를 포함한 일련의 행위는 제9호 이익분여로 부인 대상이 되었으므로, 호를 가리지 않는 ¬ Denied w를 인정사실에서 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2006. 2. 9. 대통령령 제19328호로 개정되기 전의 것) 제88조" -/
  f2 : w.decreeBefore = some 19328
  /-- [s18] 원문: "이 사건 각 유상증자에 참여하여 소외 1 회사의 신주를 시가보다 높은 1주당 5,000원의 액면가로 인수하고" -/
  f3 : w.form = .newShare
  /-- [s18] 원문: "1주당 5,000원의 액면가로 인수하고" -/
  f4 : w.price = 5000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s11] 원문: "원고가 소외 1 회사로부터 이 사건 각 신주를 시가보다 높은 액면가로 인수한 행위" -/
  a1 : AboveAny w
  /-- [s19] 원문: "원고가 특수관계자인 소외 1 회사가 실시한 이 사건 각 유상증자에 참여하여" -/
  a2 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 19328
    form := .newShare
    price := 5000
    tiesFromTaxpayer := [.officerOrEmployee]
    comparables := [{ amount := 0 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨⟨0, .comparable { amount := 0 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide⟩, Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2013두6206-2 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s20] 원문: "원심의 이러한 판단은 그 이유 설시에 다소 미흡한 점이 있으나 그 결론은 정당하고"

**미증명** (no_facts): 경제적 합리성이 없다는 판단(¬ w.rational)을 말하는 구절이 판결문에 없다. 원고와 소외 2의 특수관계를 이루는 사실(출자·임원 관계)도 없어 특수관계는 법원의 판단으로만 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [m1] 원문: "구 법인세법 시행령(2006. 2. 9. 대통령령 제19328호로 개정되기 전의 것) 제88조" -/
  f2 : w.decreeBefore = some 19328
  /-- [s19] 원문: "소외 1 회사로 하여금 원고로부터 받은 신주인수대금 등으로 자신의 채권자들에 대한 채무를 변제하게 함으로써 원고의 다른 특수관계자인 소외 2가 소외 1 회사의 채권자에 대한 보증채무를 면하게 한 일련의 행위" -/
  f3 : w.form = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s19] 원문: "원고의 다른 특수관계자인 소외 2" -/
  a1 : Related w
  /-- [s19] 원문: "원고가 소외 2에게 보증채무 해소라는 이익을 분여한 행위" -/
  a2 : w.benefitConferred

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨ha.a1, ?_⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 19328
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2013Du6206
