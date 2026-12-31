import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2003-06-13 선고 2001두9394 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2003-06-13_2001두9394.md` (sha256 `0c48bcbf9fbe92d2…`).
문장 대장: `docs/cit52/ledger/2001두9394.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2001Du9394

namespace I1

/-!
## 쟁점 2001두9394-1 — 보정용

법원의 결론: 부인하지 않는다(또는 과세관청이 든 부인의 근거가 서지 않는다)
[s10] 원문: "시가에 관한 법리를 오해하여 이 사건 주식 양도를 시행령 제46조 제2항 제4호 소정의 저가양도에 해당한다고 판단한 잘못이 있다"

**미증명** (no_facts): 법원은 경영권과 함께 양도한 가격(1주당 375,000원)을 시가로 볼 수 없다고만 했다. 규칙에서 ¬ Below w를 끌어내려면 다른 비교가격·감정가액·보충적 평가액으로도 시가가 5,000원을 넘지 않는다는 사실이 필요한데 그런 구절이 없다. 이 쟁점의 결론은 제4호 저가양도에 해당하지 않는다는 것이고, 같은 거래가 제9호로 부인된다는 결론은 쟁점 2에 있다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (8개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제4호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s8] 원문: "각 1주당 액면가인 5,000원에 양도한 사실" -/
  f3 : w.form = .transfer
  /-- [s8] 원문: "각 1주당 액면가인 5,000원에 양도한 사실" -/
  f4 : w.price = 5000
  /-- [s8] 원문: "주식회사 태평양패션에 그 중 22,800주를, 같은 해 6. 30. 역시 특수관계자인 유미코스메틱 주식회사(이하 위 태평양패션과 유미코스메틱을 합하여 '태평양패션 등'이라 함)에 14,400주를" -/
  f5 : w.qty = 37200
  /-- [s8] 원문: "비상장발행주식" -/
  f6 : w.asset = .unlistedShare
  /-- [s8] 원문: "원고 회사 및 태평양패션 등을 비롯한 태평양 그룹의 각 계열회사들" -/
  f7 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer
  /-- [s8] 원문: "1주당 375,000원(450억 원/120,000주)의 가격으로 현대 그룹 내 현대전자 등의 회사에게 각 양도한 사실" -/
  f8 : { amount := 375000 } ∈ w.comparables

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s9] 원문: "원고 회사 등이 이 사건 프로야구단의 경영권과 함께 발행주식 전부를 양도할 때의 위 거래가액은 이를 시가로 볼 수 없다" -/
  a1 : ¬ w.comparableFit { amount := 375000 }

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ ComparableOk w { amount := 375000 } := by
  intro h
  exact ha.a1 h.2.2

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    price := 5000
    qty := 37200
    asset := .unlistedShare
    tiesFromTaxpayer := [.groupAffiliate none]
    comparables := [{ amount := 375000 }] }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2001두9394-2 — 보정용

법원의 결론: 부당행위계산으로 부인한다
[s12] 원문: "이는 시행령 제46조 제2항 제9호가 정한 이익분여행위로서 부당행위계산에 해당한다고 할 것이다"

**미증명** (rule_gap): 인정사실상 행위의 형태는 자산의 양도(.transfer)이고, 규칙의 TypeMet은 양도에 대해 제4호(현행 제3호) 저가양도(Below w)만 본다. 법원은 저가양도에 해당하지 않더라도 양도를 수반하는 일련의 행위로서 장래 기대이익이 어느 정도 확정되어 있었으면 제9호 이익분여에 해당한다는 법리(2000두1355, 99두11790)로 부인했는데, 이 법리가 규칙에 없다. form을 .other로 두면 증명되지만 그것은 사실이 아니라 법원의 포섭 판단이라 인정사실로 넣지 않았다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (6개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 법인세법(1998. 12. 28. 법률 제5581호로 전문 개정되기 전의 것) 제20조" -/
  f1 : w.lawBefore = some 5581
  /-- [m1] 원문: "구 법인세법시행령(1998. 12. 31. 대통령령 제15970호로 전문 개정되기 전의 것) 제46조 제2항 제4호(현행 제88조 제1항 제3호 참조), 제9호" -/
  f2 : w.decreeBefore = some 15970
  /-- [s12] 원문: "태평양패션 등에게 이 사건 주식을 액면가로 양도함으로써" -/
  f3 : w.form = .transfer
  /-- [s8] 원문: "각 1주당 액면가인 5,000원에 양도한 사실" -/
  f4 : w.price = 5000
  /-- [s8] 원문: "비상장발행주식" -/
  f5 : w.asset = .unlistedShare
  /-- [s8] 원문: "원고 회사 및 태평양패션 등을 비롯한 태평양 그룹의 각 계열회사들" -/
  f6 : Tie.groupAffiliate none ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (3개) -/
structure Assessments (w : World) : Prop where
  /-- [s12] 원문: "특수관계자인 태평양패션 등에게 이 사건 주식을 액면가로 양도함으로써" -/
  a1 : Related w
  /-- [s12] 원문: "결과적으로 그 차액 상당의 이익을 태평양패션 등에게 분여하는 한편" -/
  a2 : w.benefitConferred
  /-- [s12] 원문: "원고 회사의 일련의 행위에 경제적 합리성이 있다고 할 수는 없으므로" -/
  a3 : ¬ w.rational

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : Related w ∧ w.benefitConferred ∧ ¬ w.rational := by
  exact ⟨ha.a1, ha.a2, ha.a3⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 5581
    decreeBefore := some 15970
    form := .transfer
    price := 5000
    asset := .unlistedShare
    tiesFromTaxpayer := [.groupAffiliate none, .officerOrEmployee]
    benefitConferred := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl, by simp [model, World.base]⟩, ⟨Or.inl ⟨.officerOrEmployee, by simp [model, World.base], trivial⟩, trivial, ?_⟩⟩
  simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

end VJK.CIT52.Cases.C2001Du9394
