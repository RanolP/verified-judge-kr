import VerifiedJudgeKr.CIT52.Rules

/-!
# 대법원 2021-09-30 선고 2017두66244 (법인세등부과처분취소)

원문: precedent-kr `세무/대법원/대법원_2021-09-30_2017두66244.md` (sha256 `cb790a5432d80e05…`).
문장 대장: `docs/cit52/ledger/2017두66244.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.CIT52.Cases.C2017Du66244

namespace I2

/-!
## 쟁점 2017두66244-2 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s28] 원문: "이익을 분여한 원고 서경과 에스텍에 대하여는 부당행위계산부인 규정을 적용하여 법인세를 부과할 수 있다고 판단하였다"

**미증명** (no_facts): 판결문에 (1) 원고 2, 원고 3의 서경 지분율(소액주주가 아님을 보일 사실)이나 법원이 특수관계를 직접 인정한 구절이 없고(s13의 '특수관계에 있는'은 피고가 본 내용이다), (2) 경제적 합리성 결여를 말하는 구절이 없다. 대법원은 원심의 법리오해가 없다고만 했다. 유형 해당(제8호 가목 이익 분여)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것, 이하 같다) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s14] 원문: "구 법인세법 시행령(2010. 6. 8. 대통령령 제22184호로 개정되기 전의 것, 이하 같다) 제88조 제1항 제8호 (가)목" -/
  f2 : w.decreeBefore = some 22184
  /-- [s12] 원문: "원고 서경은 2010. 4. 27. 에스텍을 흡수합병하였고" -/
  f3 : w.form = .capital
  /-- [s12] 원문: "2010. 4. 27. 에스텍을 흡수합병하였고" -/
  f4 : w.actDate = 20100427
  /-- [s11] 원문: "원고 주식회사 서경(이하 ‘서경’이라고 한다)은 원고 2, 원고 3이 주주인 비상장법인" -/
  f5 : Tie.shareholder {} ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "합병 전 원고 서경과 에스텍이 원고 2, 원고 3에게 이익을 분여하였다고 볼 수 있는 이상, 이는 구 법인세법 시행령 제88조 제1항 제8호 (가)목에 해당하여" -/
  a1 : w.benefitToRelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w := by
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22184
    form := .capital
    actDate := 20100427
    tiesFromTaxpayer := [.shareholder {}]
    benefitToRelated := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2017두66244-3 — 검증용(사후 검증)

법원의 결론: 부당행위계산으로 부인한다
[s32] 원문: "조세의 부담을 부당히 감소시킨 것으로 인정되므로, 원고 서경과 에스텍에 대하여 부당행위계산부인 규정을 적용하여 법인세를 부과할 수 있다고 판단하였다"

**미증명** (no_facts): 판결문에 (1) 원고 2, 원고 3의 서경 지분율(소액주주가 아님을 보일 사실)이나 법원이 특수관계를 직접 인정한 구절이 없고(s13의 '특수관계에 있는'은 피고가 본 내용이다), (2) 경제적 합리성 결여를 말하는 구절이 없다. 대법원은 원심의 법리오해가 없다고만 했다. 유형 해당(제8호 가목 이익 분여)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (5개) -/
structure Findings (w : World) : Prop where
  /-- [s14] 원문: "구 법인세법(2010. 12. 30. 법률 제10423호로 개정되기 전의 것, 이하 같다) 제52조" -/
  f1 : w.lawBefore = some 10423
  /-- [s14] 원문: "구 법인세법 시행령(2010. 6. 8. 대통령령 제22184호로 개정되기 전의 것, 이하 같다) 제88조 제1항 제8호 (가)목" -/
  f2 : w.decreeBefore = some 22184
  /-- [s12] 원문: "원고 서경은 2010. 4. 27. 에스텍을 흡수합병하였고" -/
  f3 : w.form = .capital
  /-- [s12] 원문: "2010. 4. 27. 에스텍을 흡수합병하였고" -/
  f4 : w.actDate = 20100427
  /-- [s11] 원문: "원고 주식회사 서경(이하 ‘서경’이라고 한다)은 원고 2, 원고 3이 주주인 비상장법인" -/
  f5 : Tie.shareholder {} ∈ w.tiesFromTaxpayer

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s32] 원문: "합병 전 원고 서경과 에스텍이 원고 2, 원고 3에게 이익을 분여하였다고 볼 수 있는 이상, 이는 구 법인세법 시행령 제88조 제1항 제8호 (가)목에 해당하여" -/
  a1 : w.benefitToRelated

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : TypeMet w := by
  simp only [TypeMet, hf.f3]
  exact Or.inl ha.a1

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 10423
    decreeBefore := some 22184
    form := .capital
    actDate := 20100427
    tiesFromTaxpayer := [.shareholder {}]
    benefitToRelated := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

end VJK.CIT52.Cases.C2017Du66244
