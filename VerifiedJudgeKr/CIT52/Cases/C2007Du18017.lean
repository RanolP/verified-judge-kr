import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-03-25 선고 2007두18017 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두18017.md` (sha256 `e778529028ba4dd7…`).
원심: 서울고등법원 2007-07-25 선고 2006누21537, precedent-kr `세무/하급심/서울고등법원_2007-07-25_2006누21537.md` (sha256 `1e4f337421b10dd8…`).
제1심: 서울행정법원 2006-08-18 선고 2003구합31692, precedent-kr `세무/하급심/서울행정법원_2006-08-18_2003구합31692.md` (sha256 `4754247539324777…`).
문장 대장: `docs/cit52/ledger/2007두18017.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2007Du18017

namespace I5_1

/-!
## 쟁점 2007두18017-5-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s28] 원문: "저가전대로서 부당행위계산 부인의 대상이 되나"

**미증명** (no_facts): 판결문에 저가전대가 경제적 합리성을 결여했다는 판단 구절이 없다(원심이 인용한 제1심 b193도 '특수관계자에 대한 저가 임대로 부당행위계산에 해당한다'고만 했다). 특수관계: 제1심 인정사실(b183)에 전차인이 원고의 계열회사라는 사실은 있으나, 1999년 거래에서 계열회사가 특수관계인이 되려면 대규모기업집단이어야 하는데 그 사실이나 출자비율은 하급심에도 없어 Related w를 끌어낼 수 없다. 판단 전제로 둔다. 저가: 제1심에 평당 전대료(756,000원·324,000원)와 원고의 임차단가가 있으나 전차인별로 값이 둘이고, 비교 기준인 원고의 임차료가 특수관계인 아닌 자와의 거래라는 인정이 없어 시가(Market)를 규칙으로 끌어낼 수 없다. Below w도 판단 전제로 둔다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "임차건물을 전대한 것" -/
  f1 : w.form = .lending
  /-- [제1심 서울행정법원 2006-08-18 선고 2003구합31692 · b183] 원문: "자신의 계열회사인 JMI와 중앙방송에게"
  상급심이 수긍함: [s28] "원심의 위와 같은 판단은 정당하고" -/
  f2 : w.tiesFromTaxpayer = [.groupAffiliate none]
  /-- [s28] 원문: "임차건물을 전대한 것" -/
  f3 : w.moneyLoan = some false

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고가 특수관계에 있는 중앙일보미디어인터내셔널 주식회사 및 중앙방송 주식회사에게" -/
  a1 : Related w
  /-- [s28] 원문: "자신의 임차가격보다 훨씬 낮은 가격으로 임차건물을 전대한 것은 저가전대로서" -/
  a2 : Below w

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ TypeMet w := by
  refine ⟨ha.a1, ?_⟩
  simp only [TypeMet, hf.f1]
  exact Or.inr (Or.inr ⟨by simp [hf.f3], ha.a2⟩)

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    fyStart := 20020101
    tiesFromTaxpayer := [.groupAffiliate none]
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True
    moneyLoan := some false }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨Or.inl ⟨.groupAffiliate none, by simp [model, World.base], by simp [TieQualifies, NewDecree, AnyGroup, decreeHas, model, World.base]⟩, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inr (by decide))⟩⟩⟩

#assert_no_extra_axioms consistent

end I5_1

namespace I5_2

/-!
## 쟁점 2007두18017-5-2 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s28] 원문: "부당행위계산 부인의 대상이 된다고 보기는 어렵다고 판단하였는바"

**미증명** (no_facts): 법원은 파견 직원이 원고의 고유업무도 수행한 점과 경비 분담비율을 들어 부인 대상이 아니라고만 했다. 경제적 합리성이 있다는 판단이나 유형(고가 부담·무수익)에 해당하지 않는다는 판단 구절이 따로 없고, 든 사정(고유업무 수행, 경비 분담비율)은 World 어휘로 옮길 수 없다. 원심이 인용한 제1심(b150~b157)에도 현지법인이 원고의 '자회사'라는 사실만 있고 출자비율이 없어 특수관계를 사실에서 끌어낼 수 없으며(Tie.investee의 byBase는 수치가 있어야 한다), 파견 직원의 고유업무 수행·급여 분담(b151~b153)은 World 어휘로 옮길 수 없고 경제적 합리성이 있다는 판단 구절도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "해외 현지법인에 파견한 직원의 인건비를 부담한 것" -/
  f1 : w.form = .purchase

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s28] 원문: "원고가 특수관계에 있는 해외 현지법인에 파견한 직원의 인건비를 부담한 것" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .purchase
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩⟩⟩

#assert_no_extra_axioms consistent

end I5_2

end VJK.CIT52.Cases.C2007Du18017
