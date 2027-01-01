import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2008-10-09 선고 2006두19013 (법인세부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2008-10-09_2006두19013.md` (sha256 `f816b767a55c1828…`).
문장 대장: `docs/cit52/ledger/2006두19013.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2006Du19013

namespace I1

/-!
## 쟁점 2006두19013-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s10] 원문: "‘기타 특수관계에 있는 자에게 법인의 이익을 분여한 경우’에 해당한다고 판단하였는바, 관계 법령과 기록에 비추어 살펴보면, 위와 같은 원심판단은 정당한 것으로 수긍할 수 있다"

**미증명** (no_facts): 경제적 합리성이 없다는 판단(¬ w.rational)을 말하는 구절이 없다. 원고와 KBS새마을금고의 특수관계를 이루는 사실도 판결문에 없어(원심의 '판시와 같은 사실'로만 인용) 특수관계는 판단으로만 받았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s9] 원문: "KBS새마을금고에 파견한 임직원들의 인건비를 지급한 것" -/
  f3 : w.form = .other

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고가 특수관계자인 KBS새마을금고에" -/
  a1 : Related w
  /-- [s10] 원문: "‘기타 특수관계에 있는 자에게 법인의 이익을 분여한 경우’에 해당한다고 판단하였는바" -/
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
    decreeBefore := some 15970
    form := .other
    tiesFromTaxpayer := [.officerOrEmployee]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2006두19013-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s15] 원문: "부당행위계산부인의 대상이 아니라고 판단하였는바, 관계 법령과 기록에 비추어 살펴보면, 위와 같은 원심판단은 정당하다"

이 판결이 스스로 세운 법리로 증명함: housing_aid
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m5] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항 제7호의2" -/
  f2 : w.decreeBefore = some 15970
  /-- [s15] 원문: "무연고지에 근무하는 직원들에게 무이자로 전세보증금을 대여한 것" -/
  f3 : w.form = .lending
  /-- [s15] 원문: "무이자로 전세보증금을 대여한 것" -/
  f4 : w.price = 0
  /-- [s15] 원문: "원고가 복리후생 등의 목적으로 무연고지에 근무하는 직원들에게" -/
  f5 : Tie.officerOrEmployee ∈ w.tiesFromTaxpayer
  /-- [s14] 원문: "아무런 연고가 없는 지역에 전보하는 직원에 대하여 무이자로 전세금을 지원한 점" -/
  f6 : w.relocationHousingLoan = some true
  /-- [s14] 원문: "구체적이고 세분화된 요건(전출사원 전세금지원 지침)을 마련하여 그 지원금액과 지급 및 반납을 통제하고 있는 점" -/
  f7 : w.housingLoanControlled = some true

theorem holding (w : World) (hf : Findings w) : Excepted w := by
  exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf.f3, hf.f6, hf.f7⟩))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 15970
    form := .lending
    price := 0
    tiesFromTaxpayer := [.officerOrEmployee]
    relocationHousingLoan := some true
    housingLoanControlled := some true }

theorem consistent : Findings model := by
  constructor <;> first | rfl | trivial | decide | (simp [model, World.base]; done) | exact Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩ | (simp [model, World.base, Benefit, ComparableOk]; done)

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2006두19013-3 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s18] 원문: "부당행위계산부인의 대상이라고 단정하기 어렵다고 판단하였는바, 관계 법령과 기록에 비추어 살펴보면, 위와 같은 원심판단은 정당하다"

**미증명** (circular): 다툰 점은 협찬금을 2개월 만기 어음으로 받은 것이 경제적 합리성을 결했는지 하나인데, 그 답을 법원의 판단 그대로 전제로 받고 있었다. 거기서 결론까지는 부인의 요건(¬ rational) 하나를 부정하는 것뿐이고 인정사실은 하나도 쓰지 않는다. 법원이 든 사정은 "제반 사정을 종합"한 것이어서 조문이나 다른 판결의 규칙으로 합리성을 끌어낼 수 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [판결문 전체] 해당 표기가 없다. -/
  f1 : w.lawBefore = none
  /-- [m2] 원문: "구 법인세법 시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항 제9호" -/
  f2 : w.decreeBefore = some 15970

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s18] 원문: "건전한 사회통념이나 상관행에 비추어 경제적인 합리성을 결한 비정상적인 거래로서 부당행위계산부인의 대상이라고 단정하기 어렵다" -/
  a1 : ¬ ¬ w.rational
  /-- [s18] 원문: "원고의 특수관계자인 KBS문화사업단" -/
  a2 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 15970
    tiesFromTaxpayer := [.officerOrEmployee]
    rational := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl⟩, ⟨?_, Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2006Du19013
