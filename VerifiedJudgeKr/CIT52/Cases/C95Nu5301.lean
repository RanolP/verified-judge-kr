import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 1996-05-10 선고 95누5301 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_1996-05-10_95누5301.md` (sha256 `583099047a9d6ce3…`).
문장 대장: `docs/cit52/ledger/95누5301.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C95Nu5301

namespace I1

/-!
## 쟁점 95누5301-1 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s17] 원문: "원심의 판단은 정당하고"

**미증명** (no_facts): 양도 당시(1986. 9. 11.) 한라건설 주식의 시가나 평가액, 또는 1주당 500원이 시가에 미달하지 않는다는 판단을 말하는 구절이 없다. 대법원은 제9호에 해당하지 않는다는 점, 시가 판단의 기준시기가 양도시라는 점, ○○사옥을 한라건설의 자산으로 볼 수 없다는 점만 판단했다. 거래 형태가 양도라서 유형은 저가양도(Below)로 정해지는데 그 부정을 끌어낼 전제가 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법시행령(1993. 12. 31. 대통령령 제14080호로 개정되기 전의 것) 제46조 제2항 제4호" -/
  f1 : w.decreeBefore = some 14080
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s10] 원문: "소외 1에게 금 271,000,000원에 양도하였다" -/
  f3 : w.form = .transfer
  /-- [s10] 원문: "원고는 1986. 9. 11." -/
  f4 : w.actDate = 19860911
  /-- [s10] 원문: "1주당 금 500원으로 계산하여" -/
  f5 : w.price = 500
  /-- [s10] 원문: "발행주식 542,000주" -/
  f6 : w.qty = 542000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s10] 원문: "특수관계에 있는 소외 1에게" -/
  a1 : Related w
  /-- [s17] 원문: "이를 법인세법시행령 제46조 제2항 제9호에 해당하지 아니하고" -/
  a2 : ¬ w.benefitConferred

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14080
    form := .transfer
    actDate := 19860911
    price := 500
    qty := 542000
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 95누5301-2 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s29] 원문: "이는 저가양도에 해당하지 아니한다고 본 원심의 결론은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (7개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법시행령(1993. 12. 31. 대통령령 제14080호로 개정되기 전의 것) 제46조 제2항 제4호" -/
  f1 : w.decreeBefore = some 14080
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s22] 원문: "각 양도하였다" -/
  f3 : w.form = .transfer
  /-- [s22] 원문: "기업공개가 예정되어 있던 소외 현대해상화재보험의 각 발행주식" -/
  f4 : w.asset = .unlistedShare
  /-- [s22] 원문: "각 1주당 10,000원씩" -/
  f5 : w.price = 10000
  /-- [s22] 원문: "320,000주를, 같은 소외 3에게 170,000주를 각 1주당 10,000원씩, ② 같은 해 6. 25. 위 소외 3에게 100,000주를" -/
  f6 : w.qty = 590000
  /-- [s29] 원문: "이 사건 주식이 위 상속세법시행령의 규정에 의한 평가액을 초과하는 가액으로 양도된" -/
  f8 : ∃ v, w.supplementary = some v ∧ v < w.price

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s27] 원문: "위 주식의 양도 당시 주식의 교환가치가 적정하게 반영되었다고 인정할 만한 거래의 실례는 없었다는 것이고" -/
  a1 : ∀ c, ¬ ComparableOk w c
  /-- [s22] 원문: "특수관계에 있는 소외 2에게" -/
  a2 : Related w
  /-- [s27] 원문: "위 양도주식에 대한 공신력 있는 감정기관의 감정가격에 관한 자료도 제출되어 있지 아니함이 분명한 이상, 원고가 위 소외인들에게 양도한 현대해상화재보험 주식은 양도 당시 시가가 불분명한 경우에 해당한다고 할 것이다" -/
  a3 : w.appraisals = []

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ Denied w := by
  apply not_denied_of_not_type
  simp only [TypeMet, hf.f3]
  rintro ⟨m, hm, hlt, -⟩
  obtain ⟨v, hv, hvp⟩ := hf.f8
  cases hm with
  | comparable c hc => exact ha.a1 c hc
  | listedClose _ h1 _ _ => simp [hf.f4] at h1
  | listedCloseControl _ h1 _ _ _ _ _ => simp [hf.f4] at h1
  | appraisal _ _ _ h => simp [ha.a3] at h
  | appraisalAvg _ _ _ _ h _ _ _ => simp [ha.a3] at h
  | supplementary _ _ _ h _ =>
    rw [hv] at h
    cases h
    omega
  | rate _ h _ => simp [hf.f3] at h

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14080
    form := .transfer
    asset := .unlistedShare
    price := 10000
    qty := 590000
    supplementary := some 9999
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl, ⟨9999, rfl, by decide⟩⟩, ⟨?_, Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, rfl⟩⟩
  intro c h
  simp [ComparableOk, model, World.base] at h

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 95누5301-3 — hold-out(사후 검증)

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s40] 원문: "이 점에 관한 논지 역시 이유 없다"

**미증명** (no_facts): 대법원은 순자산가액 평가에 상속세법 제9조 제4항·시행령 제5조의2를 적용할 수 없다는 법리만 말하고 상고이유를 배척했다. 올바른 방법으로 평가한 현대엔진 주식의 가액, 비교 거래나 감정가액의 유무, 8,500원이 시가에 미달하지 않는다는 판단을 말하는 구절이 없다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법시행령(1993. 12. 31. 대통령령 제14080호로 개정되기 전의 것) 제46조 제2항 제4호" -/
  f1 : w.decreeBefore = some 14080
  /-- [판결문 전체] 해당 표기가 없다. -/
  f2 : w.lawBefore = none
  /-- [s36] 원문: "1,800,000주를 양도하였다" -/
  f3 : w.form = .transfer
  /-- [s36] 원문: "1988. 5. 31." -/
  f4 : w.actDate = 19880531
  /-- [s36] 원문: "주당 8,500원씩" -/
  f5 : w.price = 8500
  /-- [s36] 원문: "1,800,000주" -/
  f6 : w.qty = 1800000

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s36] 원문: "특수관계자인 소외 4에게" -/
  a1 : Related w

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    decreeBefore := some 14080
    form := .transfer
    actDate := 19880531
    price := 8500
    qty := 1800000
    tiesFromTaxpayer := [.officerOrEmployee] }

theorem consistent : Findings model ∧ Assessments model := by
  exact ⟨⟨rfl, rfl, rfl, rfl, rfl, rfl⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩⟩⟩

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C95Nu5301
