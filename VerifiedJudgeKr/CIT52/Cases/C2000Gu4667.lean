import VerifiedJudgeKr.CIT52.Rules

/-!
# 서울행정법원 2000-11-24 선고 2000구4667 (법인세등부과처분취소)

원문: precedent-kr `세무/하급심/서울행정법원_2000-11-24_2000구4667.md` (sha256 `f67336385c7a90b0…`).
문장 대장: `docs/cit52/ledger/2000구4667.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2000Gu4667

namespace I1

/-!
## 쟁점 2000구4667-1 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s36] 원문: "특수관계자인 계열회사에 이 사건 주식을 액면가로 양도한 행위를 부당행위계산으로 보아 이를 부인하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정 되기 전의 것, 이하 '법'이라 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s9] 원문: "같은법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s20] 원문: "태평양패션 및 유미코스메틱에 이 사건 주식을 주당 5,000원에 양도하였고" -/
  f3 : w.form = .transfer
  /-- [s20] 원문: "이 사건 주식을 주당 5,000원에 양도하였고" -/
  f4 : w.price = 5000
  /-- [s21] 원문: "태평양그룹의 계열사들이 보유하고 있던 위 야구단의 주식은 같은 해 9. 15.부터 같은 해 10. 31.까지 사이에 각 1주당 375,000원(450억 원/120,000주)의 가격으로 현대전자에 66,000주, 현대자동차 주식회사에 30,000주, 현대자동차서비스 주식회사에 24,000주가 분할 양도되었는데" -/
  f5 : ∃ u, ({ amount := 375000, unrelated := u } : Comparable) ∈ w.comparables
  /-- [s9] 원문: "비상장발행주식 120,000주 중 62,800주를 보유하고 있던 중" -/
  f6 : w.asset = .unlistedShare
  /-- [s20] 원문: "태평양그룹 내의 계열회사 중 태평양패션 및 유미코스메틱에" -/
  f7 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer
  /-- [s34] 원문: "태평양그룹과 현대그룹 사이에 자유로운 거래에 의하여" -/
  f8 : ∀ c ∈ w.comparables, c.amount = 375000 → c.unrelated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "누적결손금이 발생하고 있던 특수관계자인 계열회사" -/
  a1 : Related w
  /-- [s34] 원문: "원고 회사와 그 계열회사가 현대그룹에 이 사건 프로야구단을 매각하고 그 발행주식을 양도한 가액을 객관적인 교환가치가 적정하게 반영된 시가로 봄이 상당하다" -/
  a2 : w.comparableFit { amount := 375000 }
  /-- [s30] 원문: "경제적 합리성을 무시한 부자연스럽고 불합리한 행위계산" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨u, hu⟩ := hf.f5
  have hu' : u = true := hf.f8 _ hu rfl
  subst hu'
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  refine ⟨375000, .comparable { amount := 375000 } ⟨hu, rfl, ha.a2⟩, by simp [hf.f4], ?_⟩
  simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    price := 5000
    comparables := [{ amount := 375000 }]
    asset := .unlistedShare
    tiesFromTaxpayer := [.groupAffiliate none, .officerOrEmployee]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨true, by simp [model, World.base]⟩, rfl, by simp [model, World.base], by simp [model, World.base]⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, by simp [model, World.base], by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2000구4667-2 — hold-out(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s36] 원문: "특수관계자인 계열회사에 이 사건 주식을 액면가로 양도한 행위를 부당행위계산으로 보아 이를 부인하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [s9] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정 되기 전의 것, 이하 '법'이라 한다) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [s9] 원문: "같은법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조" -/
  f2 : w.decreeBefore = some 15970
  /-- [s20] 원문: "태평양패션 및 유미코스메틱에 이 사건 주식을 주당 5,000원에 양도하였고" -/
  f3 : w.form = .transfer
  /-- [s20] 원문: "이 사건 주식을 주당 5,000원에 양도하였고" -/
  f4 : w.price = 5000
  /-- [s21] 원문: "태평양그룹의 계열사들이 보유하고 있던 위 야구단의 주식은 같은 해 9. 15.부터 같은 해 10. 31.까지 사이에 각 1주당 375,000원(450억 원/120,000주)의 가격으로 현대전자에 66,000주, 현대자동차 주식회사에 30,000주, 현대자동차서비스 주식회사에 24,000주가 분할 양도되었는데" -/
  f5 : ∃ u, ({ amount := 375000, unrelated := u } : Comparable) ∈ w.comparables
  /-- [s9] 원문: "비상장발행주식 120,000주 중 62,800주를 보유하고 있던 중" -/
  f6 : w.asset = .unlistedShare
  /-- [s20] 원문: "태평양그룹 내의 계열회사 중 태평양패션 및 유미코스메틱에" -/
  f7 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer
  /-- [s34] 원문: "태평양그룹과 현대그룹 사이에 자유로운 거래에 의하여" -/
  f8 : ∀ c ∈ w.comparables, c.amount = 375000 → c.unrelated = true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s30] 원문: "누적결손금이 발생하고 있던 특수관계자인 계열회사" -/
  a1 : Related w
  /-- [s34] 원문: "원고 회사와 그 계열회사가 현대그룹에 이 사건 프로야구단을 매각하고 그 발행주식을 양도한 가액을 객관적인 교환가치가 적정하게 반영된 시가로 봄이 상당하다" -/
  a2 : w.comparableFit { amount := 375000 }
  /-- [s30] 원문: "경제적 합리성을 무시한 부자연스럽고 불합리한 행위계산" -/
  a3 : ¬ w.rational

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : Denied w := by
  obtain ⟨u, hu⟩ := hf.f5
  have hu' : u = true := hf.f8 _ hu rfl
  subst hu'
  refine ⟨ha.a1, ?_, ha.a3⟩
  simp only [TypeMet, hf.f3]
  refine ⟨375000, .comparable { amount := 375000 } ⟨hu, rfl, ha.a2⟩, by simp [hf.f4], ?_⟩
  simp [GapOk, ThresholdOff, decreeLacks, hf.f2]

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    price := 5000
    comparables := [{ amount := 375000 }]
    asset := .unlistedShare
    tiesFromTaxpayer := [.groupAffiliate none, .officerOrEmployee]
    comparableFit := fun _ => True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, ⟨true, by simp [model, World.base]⟩, rfl, by simp [model, World.base], by simp [model, World.base]⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], by simp [TieQualifies]⟩, by simp [model, World.base], by simp [model, World.base]⟩⟩

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2000Gu4667
