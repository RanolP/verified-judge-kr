import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2026-02-12 선고 2025두34052 (취득세등경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-02-12_2025두34052.md` (sha256 `e00b5ad11a26bc3e…`).
원심: 서울행정법원 2025-05-16 선고 2024누63122, precedent-kr `일반행정/하급심/서울행정법원_2025-05-16_2024누63122.md` (sha256 `d528c7e79871b523…`).
문장 대장: `docs/acq10/ledger/2025두34052.json` (판결문의 모든 문장과 분류).

**에이전트가 옮긴 명제다. 사람 검토 전이다.**
이 파일은 `scripts/ledger/build.py`가 대장에서 만든다. 직접 고치지 않는다.
-/

set_option linter.unusedVariables false

namespace VJK.LocalTax.AcqBase.Cases.C2025Du34052

namespace I1

/-!
## 쟁점 2025두34052-1 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s18] 원문: "위와 같은 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318
  /-- [원심 서울행정법원 2025-05-16 선고 2024누63122 · a66] 원문: "원고가 해당 부분을 취득가격에 포함하여 납부한 세액은"
  상급심이 수긍함: [s18] "위와 같은 원심의 판단은 정당하고" -/
  f3 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "‘취득하는 물건의 판매를 위한 광고선전비 등의 판매비용과 그와 관련한 부대비용’ 또는 ‘그에 준하는 비용’으로 봄이 타당하다" -/
  a1 : w.forSale ∨ w.equivOut

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostUnlawful w := by
  have hd : decOn w 21975 20100101 := by simp [decOn, hf.f2]
  refine costUnlawful_of_out w hf.f3 ?_
  cases ha.a1 with
  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hd, h⟩)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    forSale := True
    costInBase := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두34052-2 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s18] 원문: "위와 같은 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318
  /-- [원심 서울행정법원 2025-05-16 선고 2024누63122 · a66] 원문: "원고가 해당 부분을 취득가격에 포함하여 납부한 세액은"
  상급심이 수긍함: [s18] "위와 같은 원심의 판단은 정당하고" -/
  f3 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고가 아파트 분양을 위해 신문광고를 하고 광고대행업자를 선정하는 과정에서 지출한 판시 판매비" -/
  a1 : w.forSale

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostUnlawful w := by
  exact costUnlawful_of_out w hf.f3 (Or.inr (Or.inr (Or.inr (Or.inl ha.a1))))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    forSale := True
    costInBase := some true }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2025두34052-3 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s18] 원문: "위와 같은 원심의 판단은 정당하고"
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (4개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318
  /-- [s16] 원문: "이 사건 음향시설 및 이 사건 주방시설" -/
  f3 : w.costKind = some .fixture
  /-- [원심 서울행정법원 2025-05-16 선고 2024누63122 · a66] 원문: "원고가 해당 부분을 취득가격에 포함하여 납부한 세액은"
  상급심이 수긍함: [s18] "위와 같은 원심의 판단은 정당하고" -/
  f4 : w.costInBase = some true

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (2개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 음향시설 및 이 사건 주방시설이 이 사건 건축물과 분리할 수 없을 정도로 부착ㆍ합체되어 일체로서 효용가치를 이루고 있다고 볼 수 없는 이상" -/
  a1 : ¬ w.attachedFacility
  /-- [원심 서울행정법원 2025-05-16 선고 2024누63122 · a64] 원문: "이 사건 음향시설 및 주방시설의 대부분은 건축물인 커뮤니티시설과 확연히 구별되는 별개의 동산으로 구성되어 있고, 이 사건 건축물로부터 분리하여 다른 장소에 설치하더라도 그 용법에 따라 사용하는 것이 충분히 가능해 보인다(그 중 배관 및 배선공사가 필요한 천장 스피커 등을 이 사건 건축물에서 분리하게 되면 기존의 효용가치가 저감될 것으로 보이기는 하나, 그 물리적 구조ㆍ용도ㆍ기능 등에 비추어 이 사건 건축물과 도저히 분리할 수 없을 정도로 부착ㆍ합체되어 있다고 단정하기는 어렵고, 오히려 이와 독립하여 별개의 거래상 객체가 되거나 경제적 효용을 가질 수 있다고 봄이 상당하다)"
  상급심이 수긍함: [s18] "위와 같은 원심의 판단은 정당하고" -/
  a2 : w.otherObject

theorem holding (w : World) (hf : Findings w) (ha : Assessments w) : CostUnlawful w := by
  exact costUnlawful_of_out w hf.f4 (Or.inr (Or.inr (Or.inl ha.a2)))

#assert_no_extra_axioms holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    costKind := some .fixture
    costInBase := some true
    otherObject := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I3

namespace I4

/-!
## 쟁점 2025두34052-4 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 적법하다
[s18] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (no_facts): 다투어지는 신고가 종전 부동산 취득비용을 과세표준에 넣었다는 것은 '취득세 과세표준에서 제외되어야 한다는 원고 주장'이라는 당사자 주장 구절에만 나온다. 법원이 인정한 사실로 적은 구절이 없다. 지급원인이 취득시기 이전에 생겼다는 구절도 없다. 포함 근거가 있다는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s17] 원문: "이 사건 건축물을 취득하기 위해 필수적으로 발생하는 비용으로 봄이 타당하다" -/
  a1 : w.necessaryPrep

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ∃ g, CostGroundMet w g := by
  exact ⟨.prep, ha.a1⟩

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    necessaryPrep := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I4

end VJK.LocalTax.AcqBase.Cases.C2025Du34052
