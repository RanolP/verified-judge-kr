import VerifiedJudgeKr.LocalTax.AcqBase.Rules

/-!
# 대법원 2026-02-12 선고 2025두34052 (취득세등경정거부처분취소)

원문: precedent-kr `세무/대법원/대법원_2026-02-12_2025두34052.md` (sha256 `e00b5ad11a26bc3e…`).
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

**미증명** (no_facts): 다투어지는 신고(경정거부처분의 대상)가 이 조합운영비를 과세표준에 넣었다고 말하는 구절이 없다. 판결문은 '취득가격에서 제외되어야 한다'고만 한다. 제외 사유(CostOut)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "‘취득하는 물건의 판매를 위한 광고선전비 등의 판매비용과 그와 관련한 부대비용’ 또는 ‘그에 준하는 비용’으로 봄이 타당하다" -/
  a1 : w.forSale ∨ w.equivOut

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CostOut w := by
  have hd : decOn w 21975 20100101 := by simp [decOn, hf.f2]
  cases ha.a1 with
  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hd, h⟩)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    forSale := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I1

namespace I2

/-!
## 쟁점 2025두34052-2 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s18] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (no_facts): 다투어지는 신고(경정거부처분의 대상)가 이 판매비를 과세표준에 넣었다고 말하는 구절이 없다. 판결문은 '취득가격에 포함된다고 볼 수 없고'라고만 한다. 제외 사유(CostOut)만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (2개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "원고가 아파트 분양을 위해 신문광고를 하고 광고대행업자를 선정하는 과정에서 지출한 판시 판매비 또한 구 지방세법 시행령 제18조 제2항 제1호, 제5호에 따라 취득가격에 포함된다고 볼 수 없고" -/
  a1 : w.forSale ∨ w.equivOut

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : CostOut w := by
  have hd : decOn w 21975 20100101 := by simp [decOn, hf.f2]
  cases ha.a1 with
  | inl h => exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  | inr h => exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hd, h⟩)))

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    forSale := True }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

#assert_no_extra_axioms consistent

end I2

namespace I3

/-!
## 쟁점 2025두34052-3 — 검증용(사후 검증)

법원의 결론: 처분(신고)이 삼은 과세표준이 위법하다
[s18] 원문: "위와 같은 원심의 판단은 정당하고"

**미증명** (no_facts): 다투어지는 신고(경정거부처분의 대상)가 이 설치 비용을 과세표준에 넣었다고 말하는 구절이 없다. 판결문은 '취득가격에 포함되어서는 안 된다'고만 한다. 이름을 든 간접비용도 아니고 부합·부수 시설물의 설치비도 아니라는 것만 부분 증명했다.
-/

/-- 인정사실: 법원이 인정한 사실 문장만 옮겼다. (3개) -/
structure Findings (w : World) : Prop where
  /-- [m1] 원문: "구 지방세법(2019. 12. 31. 법률 제16855호로 개정되기 전의 것) 제10조 제1항" -/
  f1 : w.lawBefore = some 16855
  /-- [m1] 원문: "구 지방세법 시행령(2019. 12. 31. 대통령령 제30318호로 개정되기 전의 것) 제18조 제1항 제4호, 제8호" -/
  f2 : w.decreeBefore = some 30318
  /-- [s16] 원문: "이 사건 음향시설 및 이 사건 주방시설" -/
  f3 : w.costKind = some .fixture

/-- 법원의 판단을 전제로 받음: 원자 사실로 풀지 못한 평가적 판단. (1개) -/
structure Assessments (w : World) : Prop where
  /-- [s16] 원문: "이 사건 음향시설 및 이 사건 주방시설이 이 사건 건축물과 분리할 수 없을 정도로 부착ㆍ합체되어 일체로서 효용가치를 이루고 있다고 볼 수 없는 이상" -/
  a1 : ¬ w.attachedFacility

/-- 부분 증명: 결론 전체가 아니라 그 일부만 증명했다(증명됨으로 세지 않는다). -/
theorem partial_holding (w : World) (hf : Findings w) (ha : Assessments w) : ¬ CostGroundMet w .named ∧ ¬ CostGroundMet w .attached := by
  refine ⟨?_, ha.a1⟩
  simp [CostGroundMet, NamedIn, hf.f3, decOn, hf.f2]

#assert_no_extra_axioms partial_holding

/-- 위 가정을 모두 만족하는 모델(가정이 서로 모순되지 않음을 보인다). -/
def model : World :=
  { World.base with
    lawBefore := some 16855
    decreeBefore := some 30318
    costKind := some .fixture }

theorem consistent : Findings model ∧ Assessments model := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_⟩⟩ <;> simp [model, World.base]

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
