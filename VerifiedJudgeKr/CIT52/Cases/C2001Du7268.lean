import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2002-09-04 선고 2001두7268 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2002-09-04_2001두7268.md` (sha256 `5236a3d79cb18f75…`).
문장 대장: `docs/cit52/ledger/2001두7268.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2001Du7268

namespace I1

/-!
## 쟁점 2001두7268-1 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "원심의 위와 같은 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s15] 원문: "광업권을 540억 원에 매입하고" -/
  f3 : w.form = .purchase
  /-- [s15] 원문: "광업권을 540억 원에 매입하고" -/
  f4 : w.price = 54000000000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "특수관계 있는 자인 소외인" -/
  a1 : Related w
  /-- [s15] 원문: "시가 19억여 원의 광업권" -/
  a2 : ∃ m, Market w m ∧ m < 2000000000
  /-- [s15] 원문: "모두 경제적 합리성이 없는 비정상적인 거래" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨m, hm, hlt⟩ := ha.a2
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  exact Or.inl ⟨m, hm, by rw [hf.f4]; omega, Or.inl (Or.inl (by simp [decreeLacks, hf.f2]))⟩

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .purchase
    price := 54000000000
    comparables := [{ amount := 1 }]
    comparableFit := fun _ => True
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ⟨1, .comparable { amount := 1 } ⟨by simp [model, World.base], rfl, trivial⟩, by decide⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두7268-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s16] 원문: "원심의 위와 같은 인정과 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 개정되기 전의 것) 제46조 제2항" -/
  f2 : w.decreeBefore = some 15970
  /-- [s15] 원문: "금전을 대여한 것" -/
  f3 : w.form = .lending
  /-- [s15] 원문: "상환기한을 제대로 정하지 아니하면서" -/
  f4 : w.fixedTerm = false
  /-- [s15] 원문: "원금에 당좌대월이자율만 덧붙여 상환하기로 약정하여" -/
  f5 : w.price = w.overdraftRate
  /-- [s15] 원문: "당좌대월이자율보다 높은 이자율로 차입금을 조달하면서도" -/
  f6 : ∃ h, w.higherBorrowingRate = some h ∧ w.overdraftRate < h
  /-- [s15] 원문: "소외인이 경영하는 개인업체인 한보상사에게" -/
  f7 : w.toBusiness = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s15] 원문: "특수관계 있는 자인 소외인" -/
  a1 : Related w
  /-- [s15] 원문: "모두 경제적 합리성이 없는 비정상적인 거래" -/
  a2 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨h, hh, hlt⟩ := hf.f6
  refine ⟨ha.a1, ?_, ha.a2⟩
  simp only [TypeMet, hf.f3]
  refine Or.inl ⟨h, .higher h ?_ ?_ ?_ hh (Int.le_of_lt hlt) ?_ ?_, by rw [hf.f5]; exact hlt, ?_⟩
  · simp [Rate2011Off, decreeLacks, hf.f2]
  · simp [Rate2009Off, decreeLacks, hf.f2]
  · simp [Rate2007Off, decreeLacks, hf.f2]
  · simp [OverdraftAgreed, hf.f4]
  · simp [Housing2004On, decreeHas, hf.f2]
  · simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .lending
    higherBorrowingRate := some 1
    toBusiness := true
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, ⟨1, rfl, by decide⟩, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2001Du7268
