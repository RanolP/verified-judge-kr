import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2010-03-25 선고 2007두18017 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2010-03-25_2007두18017.md` (sha256 `e778529028ba4dd7…`).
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

**미증명** (no_facts): 판결문에 저가전대가 경제적 합리성을 결여했다는 판단 구절이 없다(원심의 인정사실도 '판시와 같은 사실'로만 적혀 있다). 특수관계와 저가는 법원의 판단 구절로만 받았고, 관계의 내용·전대료·시가의 사실도 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (1개) -/
structure Findings (w : World) : Prop where
  /-- [s28] 원문: "임차건물을 전대한 것" -/
  f1 : w.form = .lending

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
  exact ha.a2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    form := .lending
    tiesFromTaxpayer := [.officerOrEmployee]
    price := 0
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide, Or.inl (Or.inr (by decide))⟩⟩⟩

#assert_no_extra_axioms consistent

end I5_1

namespace I5_2

/-!
## 쟁점 2007두18017-5-2 — 보정용

법원의 결론: 부인하지 않는다
[s28] 원문: "부당행위계산 부인의 대상이 된다고 보기는 어렵다고 판단하였는바"

**미증명** (no_facts): 법원은 파견 직원이 원고의 고유업무도 수행한 점과 경비 분담비율을 들어 부인 대상이 아니라고만 했다. 경제적 합리성이 있다는 판단이나 유형(고가 부담·무수익)에 해당하지 않는다는 판단 구절이 따로 없고, 든 사정(고유업무 수행, 경비 분담비율)은 World 어휘로 옮길 수 없다.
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
